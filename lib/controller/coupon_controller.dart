import 'package:adminluxeaura/core/class/statusRequest.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/datasource/remote/coupon_data.dart';
import 'package:adminluxeaura/data/model/coupon_model.dart';
import 'package:adminluxeaura/view/widget/dialog/confirmation_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart';

abstract class CouponController extends GetxController {
  addCoupon(
    String nameCoupon,
    String countCoupon,
    String discountCoupon,
    String expireDateCoupon,
    BuildContext context,
    bool isDarkMode,
  );

  viewCoupon();

  updateFilter(String filterType);

  updateSort(String sortBy);

  List<CouponModel> getFilteredCoupons();

  deleteCoupon(String couponId, BuildContext context, bool isDarkMode);
}

class CouponControllerImp extends CouponController
    with GetSingleTickerProviderStateMixin {
  // ================== FORM ==================
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // ================== TEXT CONTROLLERS ==================
  late TextEditingController nameController;
  late TextEditingController countController;
  late TextEditingController discountController;
  late TextEditingController expiryDateController;

  // ================== DATE ==================
  DateTime? selectedExpiryDate;

  // ================== LOADING ==================
  bool isLoading = false;

  // ================== LIST DATA ==================
  List<CouponModel> data = [];

  // ================== FILTER AND SORT ==================
  String filterType = 'all';
  String sortBy = 'expiry';

  // ================== FILTERED DATA ==================
  List<CouponModel> filteredData = [];

  // ================== ANIMATION ==================
  late AnimationController animationController;
  late Animation<double> scaleAnimation;
  late Animation<double> fadeAnimation;

  // ================== STATUS ==================
  late StatusRequest statusRequest;
  CouponData couponData = CouponData(Get.find());

  @override
  void onInit() {
    super.onInit();
    nameController = TextEditingController();
    countController = TextEditingController(text: '1');
    discountController = TextEditingController(text: '10');
    expiryDateController = TextEditingController();
    viewCoupon();
    selectedExpiryDate = DateTime.now().add(Duration(days: 30));
    updateExpiryDateText();
    animationController = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );
    scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeOutBack),
    );
    fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeIn),
    );
    animationController.forward();

    // ======= Listener =======
    nameController.addListener(() => update());
    countController.addListener(() => update());
    discountController.addListener(() => update());
    expiryDateController.addListener(() => update());
    update();

  }

  void updateExpiryDateText() {
    expiryDateController.text = DateFormat(
      'yyyy-MM-dd – HH:mm',
    ).format(selectedExpiryDate!);
  }

  @override
  void onClose() {
    animationController.dispose();
    nameController.dispose();
    countController.dispose();
    discountController.dispose();
    expiryDateController.dispose();
    super.onClose();
  }

  // ================== API ==================
  @override
  addCoupon(
    String nameCoupon,
    String countCoupon,
    String discountCoupon,
    String expireDateCoupon,
    BuildContext context,
    bool isDarkMode,
  ) async {
    isLoading = true;
    update();
    //======= تحقق من القيم الرقمية =======
    final int? count = int.tryParse(countCoupon);
    final int? discount = int.tryParse(discountCoupon);
    if (count == null || discount == null) {
      isLoading = false;
      update();
      ConfirmationDialog.showWarningDialog(
        context: context,
        title: "خطأ في الإدخال",
        message: "عدد الاستخدامات ونسبة الخصم يجب أن تكون أرقام فقط",
        onConfirm: () {},
        isDarkMode: isDarkMode,
      );
      return;
    }
    if (count <= 0 || discount <= 0 || discount > 100) {
      isLoading = false;
      update();
      ConfirmationDialog.showWarningDialog(
        context: context,
        title: "قيمة غير صحيحة",
        message: "تأكد أن عدد الاستخدامات أكبر من صفر ونسبة الخصم بين 1 و 100",
        onConfirm: () {},
        isDarkMode: isDarkMode,
      );

      return;
    }
    var response = await couponData.addCouponData(
      nameCoupon,
      countCoupon,
      discountCoupon,
      expireDateCoupon,
    );
    if (response['status'] == 'success') {
      isLoading = false;
      viewCoupon();
      update();
      Get.back();
      nameController.clear();
      countController.clear();
      discountController.clear();
      expiryDateController.clear();
      ConfirmationDialog.showSuccessDialog(
        context: context,
        title: "نجاح",
        message: "تم إضافة الكوبون بنجاح",
        onConfirm: () {},
        isDarkMode: isDarkMode,
      );
    } else {
      isLoading = false;
      update();
      Get.snackbar(
        "خطأ",
        "لم يتم إضافة الكوبون، حاول مرة أخرى",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        duration: const Duration(seconds: 3),
      );
    }
    update();
  }

  @override
  deleteCoupon(String couponId, BuildContext context, bool isDarkMode) async {
    var response = await couponData.deleteCouponData(couponId);
    if (response['status'] == 'success') {
      viewCoupon();
      update();
      ConfirmationDialog.showSuccessDialog(
        context: context,
        title: "تم الحذف بنجاح",
        message: "تم حذف الكوبون نهائيًا، لا يمكن التراجع عن هذا الإجراء.",
        onConfirm: () {},
        isDarkMode: isDarkMode,
      );
    } else {
      ConfirmationDialog.showWarningDialog(
        context: context,
        title: "فشل الحذف",
        message: "لم يتم حذف الكوبون، حاول مرة أخرى.",
        onConfirm: () {},
        isDarkMode: isDarkMode,
      );
    }
  }

  @override
  viewCoupon() async {
    data.clear();
    var response = await couponData.viewCouponData();
    if (response['status'] == "success") {
      List listDataCouponResponse = response['data'];
      data.addAll(listDataCouponResponse.map((e) => CouponModel.fromJson(e)));
      applyFilterAndSort();
    }
    update();
  }

  @override
  void updateFilter(String newFilterType) {
    filterType = newFilterType;
    applyFilterAndSort();
    update();
  }

  @override
  updateSort(String newSortBy) {
    sortBy = newSortBy;
    applyFilterAndSort();
    update();
  }

  applyFilterAndSort() {
    List<CouponModel> filtered = List.from(data);

    // ================== Apply filter ==================
    switch (filterType) {
      case 'active':
        filtered = filtered.where((c) => c.isActive).toList();
        break;
      case 'expired':
        filtered = filtered.where((c) => c.isExpiredFiltered).toList();
        break;
      case 'soon':
        filtered = filtered.where((c) => c.isExpiringSoonFiltered).toList();
        break;
      case 'all':
      default:
        // No filter applied
        break;
    }

    // ================== Apply sort ==================
    filtered.sort((a, b) {
      switch (sortBy) {
        case 'expiry':
          return a.couponExpireDate.compareTo(b.couponExpireDate);
        case 'usage':
          final aUsage =
              a.couponUsedCount / (a.couponCount == 0 ? 1 : a.couponCount);
          final bUsage =
              b.couponUsedCount / (b.couponCount == 0 ? 1 : b.couponCount);
          return bUsage.compareTo(aUsage);
        case 'discount':
          return b.couponDiscount.compareTo(a.couponDiscount);
        case 'name':
          return a.couponName.compareTo(b.couponName);
        default:
          return 0;
      }
    });

    filteredData = filtered;
  }

  @override
  List<CouponModel> getFilteredCoupons() {
    return filteredData;
  }

  Future<void> selectExpiryDateFu(BuildContext context, bool isDarkMode) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedExpiryDate ?? DateTime.now().add(Duration(days: 30)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColor.primaryColor,
              onPrimary: Colors.white,
              surface: isDarkMode ? Color(0xFF2D2D44) : Colors.white,
              onSurface: isDarkMode ? Colors.white : AppColor.black,
            ),
            dialogBackgroundColor: isDarkMode
                ? Color(0xFF1E1E2E)
                : Colors.white,
          ),
          child: child!,
        );
      },
    );
    if (pickedDate != null) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: AppColor.primaryColor,
                onPrimary: Colors.white,
                surface: isDarkMode ? Color(0xFF2D2D44) : Colors.white,
                onSurface: isDarkMode ? Colors.white : AppColor.black,
              ),
              dialogBackgroundColor: isDarkMode
                  ? Color(0xFF1E1E2E)
                  : Colors.white,
            ),
            child: child!,
          );
        },
      );
      if (pickedTime != null) {
        selectedExpiryDate = DateTime(
          pickedDate.year,
          pickedDate.month,
          pickedDate.day,
          pickedTime.hour,
          pickedTime.minute,
        );
        updateExpiryDateText();
        update();
      }
    }
  }
}
