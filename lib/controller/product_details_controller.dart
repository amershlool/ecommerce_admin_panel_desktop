import 'dart:io';
import 'package:adminluxeaura/controller/add_item_controller.dart';
import 'package:adminluxeaura/controller/item_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/datasource/remote/item_data.dart';
import 'package:adminluxeaura/data/datasource/remote/product_details_data.dart';
import 'package:adminluxeaura/data/model/product_details_model.dart';
import 'package:adminluxeaura/view/widget/dialog/confirmation_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

abstract class ProductDetailsController extends GetxController {
  getData(String itemId);
  uploadNewImage();
  setFeatured(bool value);
  switchMainImage(BuildContext context, bool isDarkMode);
  toggleEditMode();
  toggleFeatured();
  setActive(bool value);
  setNewProduct(bool value);
  deleteImage(
      int index,
      BuildContext context,
      bool isDarkMode,
      String nameImage,
      );
  saveProduct();
  deleteProduct();
  updateProduct(bool isDarkMode, BuildContext context);

  // دوال جديدة للتحكم بالألوان والمقاسات حسب السيناريو
  void selectColor(ColorsModel color);
  void clearSelectedColor();
  void addNewColor();
  void selectSize(SizesModel size);
  void clearSelectedSize();
  void addNewSize();
  bool isColorSelected(ColorsModel color);
  bool isSizeSelected(SizesModel size);
}

class ProductDetailsControllerImp extends ProductDetailsController {
  ItemControllerImp itemControllerImp = Get.find();
  AddItemControllerImp addItemControllerImp = Get.find();

  // البيانات المستلمة من API
  ProductDetailsModel? productDetails;
  ItemData itemData = ItemData(Get.find());

  // القوائم لعرض الخيارات المتاحة فقط
  List<ColorsModel> availableColors = [];
  List<SizesModel> availableSizes = [];

  // الخيارات المحددة للمنتج
  ColorsModel? selectedColor;
  SizesModel? selectedSize;

  // حالة التطبيق
  bool isEditing = false;
  bool isActive = false;
  bool isNewProduct = false;
  bool isFeatured = false;

  // Controllers للنصوص الأساسية
  late TextEditingController arabicNameController;
  late TextEditingController englishNameController;
  late TextEditingController arabicDescriptionController;
  late TextEditingController englishDescriptionController;
  late TextEditingController brandController;
  late TextEditingController priceController;
  late TextEditingController superPriceController;
  late TextEditingController countSuperPriceController;
  late TextEditingController discountController;
  late TextEditingController stockController;

  // Controllers لإضافة خيارات جديدة
  late TextEditingController newColorNameController;
  late TextEditingController newColorCodeController;
  late TextEditingController newSizeNameController;

  ProductDetailsData productDetailsData = ProductDetailsData(Get.find());

  // الصور
  List<String> localImages = [];
  List<ImagesModel> productImages = [];

  @override
  void onInit() {
    super.onInit();
    _initializeControllers();
    update();

  }

  void _initializeControllers() {
    arabicNameController = TextEditingController();
    englishNameController = TextEditingController();
    arabicDescriptionController = TextEditingController();
    englishDescriptionController = TextEditingController();
    brandController = TextEditingController();
    priceController = TextEditingController();
    superPriceController = TextEditingController();
    countSuperPriceController = TextEditingController();
    discountController = TextEditingController();
    stockController = TextEditingController();

    // Controllers لإضافة خيارات جديدة
    newColorNameController = TextEditingController();
    newColorCodeController = TextEditingController();
    newSizeNameController = TextEditingController();
  }

  @override
  void onClose() {
    arabicNameController.dispose();
    englishNameController.dispose();
    arabicDescriptionController.dispose();
    englishDescriptionController.dispose();
    brandController.dispose();
    priceController.dispose();
    superPriceController.dispose();
    countSuperPriceController.dispose();
    discountController.dispose();
    stockController.dispose();
    newColorNameController.dispose();
    newColorCodeController.dispose();
    newSizeNameController.dispose();
    super.onClose();
  }

  @override
  Future<void> getData(String itemId) async {
    try {
      final response = await productDetailsData.viewItemDetails(itemId);

      if (response['status'] == 'success' && response['data'] != null) {
        productDetails = ProductDetailsModel.fromJson(response);

        // تحديث القوائم
        productImages = productDetails?.images ?? [];
        availableColors = productDetails?.colors ?? [];
        availableSizes = productDetails?.sizes ?? [];

        if (productDetails?.product != null) {
          final product = productDetails!.product!;

          // تعبئة controllers الأساسية
          arabicNameController.text = product.itemsNameAr ?? '';
          englishNameController.text = product.itemsNameEn ?? '';
          arabicDescriptionController.text = product.itemsDescriptionAr ?? '';
          englishDescriptionController.text = product.itemsDescriptionEn ?? '';
          brandController.text = product.itemBrand ?? '';
          priceController.text = product.itemsPrice ?? '0.0';
          superPriceController.text = product.superPrice?.toString() ?? '0.0';
          countSuperPriceController.text = product.countSuperPrice?.toString() ?? '0';
          discountController.text = (product.itemsDiscount ?? 0).toString();
          stockController.text = (product.itemsCount ?? 0).toString();

          // تعيين اللون المحدد للمنتج
          _setSelectedColorFromProduct();

          // تعيين المقاس المحدد للمنتج
          _setSelectedSizeFromProduct();

          // تعبئة الحالات
          isActive = (product.itemsActive ?? 0) == 1;
          isNewProduct = (product.isNew ?? 0) == 1;
          isFeatured = (product.isFeatured ?? 0) == 1;
        }

        update();
      } else {
        Get.snackbar(
          'خطأ',
          'فشل في تحميل بيانات المنتج',
          backgroundColor: AppColor.dangerColor,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'خطأ',
        'حدث خطأ أثناء تحميل البيانات: $e',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
    }
  }

  void _setSelectedColorFromProduct() {
    if (productDetails?.product != null) {
      final product = productDetails!.product!;

      if (product.itemsColorName != null && product.itemsColorName!.isNotEmpty &&
          product.itemsColorCode != null && product.itemsColorCode!.isNotEmpty) {

        // البحث عن اللون في القائمة المتاحة
        final matchingColor = availableColors.firstWhere(
              (color) => _normalizeHex(color.colorHex ?? '') ==
              _normalizeHex(product.itemsColorCode!),
          orElse: () => ColorsModel(colorName: '', colorHex: ''),
        );

        if (matchingColor.colorName != null && matchingColor.colorName!.isNotEmpty) {
          selectedColor = matchingColor;
        }
      }
    }
  }

  void _setSelectedSizeFromProduct() {
    if (productDetails?.product != null) {
      final product = productDetails!.product!;

      if (product.itemsSizeName != null && product.itemsSizeName!.isNotEmpty) {
        // البحث عن المقاس في القائمة المتاحة
        final matchingSize = availableSizes.firstWhere(
              (size) => size.sizeName?.toLowerCase() == product.itemsSizeName!.toLowerCase(),
          orElse: () => SizesModel(sizeName: ''),
        );

        if (matchingSize.sizeName != null && matchingSize.sizeName!.isNotEmpty) {
          selectedSize = matchingSize;
        }
      }
    }
  }

  String _normalizeHex(String hex) {
    if (hex.isEmpty) return '';
    hex = hex.toUpperCase().replaceAll('#', '').replaceAll('0X', '');
    if (hex.length == 6) {
      hex = 'FF$hex';
    }
    return hex;
  }

  // ========== دوال التحكم بالألوان ==========

  @override
  void selectColor(ColorsModel color) {
    print('selectColor called: ${color.colorName}'); // ✅ إضافة طباعة للتتبع
    selectedColor = color;
    update();
    print('selectedColor updated: ${selectedColor?.colorName}'); // ✅ تأكيد التحديث
  }

  @override
  void clearSelectedColor() {
    selectedColor = null;
    update();
  }

  @override
  bool isColorSelected(ColorsModel color) {
    if (selectedColor == null || color.colorHex == null) return false;
    return _normalizeHex(selectedColor!.colorHex!) == _normalizeHex(color.colorHex!);
  }

  @override
  void addNewColor() {
    if (newColorNameController.text.isNotEmpty && newColorCodeController.text.isNotEmpty) {
      final newColor = ColorsModel(
        colorName: newColorNameController.text.trim(),
        colorHex: _formatColorHex(newColorCodeController.text.trim()),
      );

      // التحقق من عدم تكرار اللون
      final normalizedNewHex = _normalizeHex(newColor.colorHex ?? '');
      final isDuplicate = availableColors.any((color) =>
      _normalizeHex(color.colorHex ?? '') == normalizedNewHex
      );

      if (!isDuplicate) {
        availableColors.add(newColor);

        // تلقائياختيار اللون المضاف حديثاً
        selectColor(newColor);
        addItemControllerImp.addNewColorViaAPI(newColor.colorName!, newColor.colorHex!);
        addItemControllerImp.fetchColorsFromAPI();
        update();
        Get.snackbar(
          'نجاح',
          'تم إضافة اللون الجديد إلى القائمة',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          'تنبيه',
          'هذا اللون موجود مسبقاً في القائمة',
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
      }

      newColorNameController.clear();
      newColorCodeController.clear();
      update();
    } else {
      Get.snackbar(
        'خطأ',
        'يرجى إدخال اسم اللون وكود اللون',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
    }
  }

  // ========== دوال التحكم بالمقاسات ==========

  @override
  void selectSize(SizesModel size) {
    selectedSize = size;
    update();
  }

  @override
  void clearSelectedSize() {
    selectedSize = null;
    update();
  }

  @override
  bool isSizeSelected(SizesModel size) {
    if (selectedSize == null || size.sizeName == null) return false;
    return selectedSize!.sizeName!.toLowerCase() == size.sizeName!.toLowerCase();
  }

  @override
  void addNewSize() {
    if (newSizeNameController.text.isNotEmpty) {
      final newSize = SizesModel(
        sizeName: newSizeNameController.text.trim(),
      );

      // التحقق من عدم تكرار المقاس
      final isDuplicate = availableSizes.any((size) =>
      size.sizeName?.toLowerCase() == newSize.sizeName?.toLowerCase()
      );

      if (!isDuplicate) {
        availableSizes.add(newSize);

        // تلقائياختيار المقاس المضاف حديثاً
        selectSize(newSize);
        addItemControllerImp.addNewSizeViaAPI(newSize.sizeName!);
        addItemControllerImp.fetchColorsFromAPI();
        update();

        Get.snackbar(
          'نجاح',
          'تم إضافة المقاس الجديد إلى القائمة',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          'تنبيه',
          'هذا المقاس موجود مسبقاً في القائمة',
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
      }

      newSizeNameController.clear();
      update();
    } else {
      Get.snackbar(
        'خطأ',
        'يرجى إدخال اسم المقاس',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
    }
  }

  // ========== دوال التحديث والحفظ ==========

  @override
  Future<void> updateProduct(bool isDarkMode, BuildContext context) async {
    if (!_validateUpdateData()) {
      return;
    }

    final body = _prepareUpdateBody();
    _showLoadingDialog(context, isDarkMode);

    try {
      if (localImages.isNotEmpty) {
        await uploadNewImage();
      }

      var response = await itemData.updateProduct(body);
      Navigator.of(context, rootNavigator: true).pop();

      if (response['status'] == 'success') {
        _handleUpdateSuccess(context, isDarkMode);
      } else {
        _handleUpdateFailure(response);
      }
    } catch (e) {
      Navigator.of(context, rootNavigator: true).pop();
      _handleUpdateError(e);
    }
  }

  Map<String, dynamic> _prepareUpdateBody() {
    return {
      "item_id": itemId,
      "name_ar": arabicNameController.text.trim(),
      "name_en": englishNameController.text.trim(),
      "desc_ar": arabicDescriptionController.text.trim(),
      "desc_en": englishDescriptionController.text.trim(),
      "brand": brandController.text.trim(),
      "price": priceController.text.trim(),
      "discount": discountController.text.trim(),
      "stock": stockController.text.trim(),
      "is_active": isActive ? "1" : "0",
      "is_new": isNewProduct ? "1" : "0",
      "isFeatured": isFeatured ? "1" : "0",
      "superPrice": superPriceController.text.trim(),
      "countSuperPrice": countSuperPriceController.text.trim(),

      // إرسال اللون المحدد (إن وجد)
      "items_color_name": selectedColor?.colorName ?? '',
      "items_color_code": selectedColor != null
          ? _formatColorHex(selectedColor!.colorHex ?? '')
          : '',

      // إرسال المقاس المحدد (إن وجد)
      "items_size_name": selectedSize?.sizeName ?? '',
    };
  }

  bool _validateUpdateData() {
    if (arabicNameController.text.isEmpty) {
      Get.snackbar(
        'خطأ',
        'يرجى إدخال الاسم بالعربية',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
      return false;
    }

    final price = double.tryParse(priceController.text);
    if (price == null || price <= 0) {
      Get.snackbar(
        'خطأ',
        'يرجى إدخال سعر صحيح',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
      return false;
    }

    final superPrice = double.tryParse(superPriceController.text);
    if (superPrice == null || superPrice < 0) {
      Get.snackbar(
        'خطأ',
        'يرجى إدخال سعر Super صحيح',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
      return false;
    }

    final countSuper = int.tryParse(countSuperPriceController.text);
    if (countSuper == null || countSuper < 0) {
      Get.snackbar(
        'خطأ',
        'يرجى إدخال عدد Super صحيح',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
      return false;
    }

    final discount = int.tryParse(discountController.text);
    if (discount == null || discount < 0 || discount > 100) {
      Get.snackbar(
        'خطأ',
        'نسبة الخصم يجب أن تكون بين 0 و 100',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
      return false;
    }

    final stock = int.tryParse(stockController.text);
    if (stock == null || stock < 0) {
      Get.snackbar(
        'خطأ',
        'يرجى إدخال كمية مخزون صحيحة',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
      return false;
    }

    return true;
  }

  void _handleUpdateSuccess(BuildContext context, bool isDarkMode) {
    ConfirmationDialog.showSuccessDialog(
      context: context,
      title: "تم تحديث البيانات بنجاح",
      message: "تم تحديث بيانات المنتج رقم $itemId بنجاح",
      onConfirm: () {},
      isDarkMode: isDarkMode,
    );

    isEditing = false;
    getData(itemId);
    localImages.clear();
    itemControllerImp.viewItem();
    update();
  }

  void _handleUpdateFailure(Map<String, dynamic> response) {
    Get.snackbar(
      'خطأ',
      'فشل في تحديث البيانات: ${response['message'] ?? 'خطأ غير معروف'}',
      backgroundColor: AppColor.dangerColor,
      colorText: Colors.white,
    );
  }

  void _handleUpdateError(dynamic e) {
    Get.snackbar(
      'خطأ',
      'حدث خطأ أثناء التحديث: ${e.toString()}',
      backgroundColor: AppColor.dangerColor,
      colorText: Colors.white,
    );
  }

  void _showLoadingDialog(BuildContext context, bool isDarkMode) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDarkMode ? Colors.grey[900] : Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text(
                  'جاري تحديث البيانات...',
                  style: TextStyle(
                    color: isDarkMode ? Colors.white : Colors.black,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ========== دوال الصور ==========

  @override
  Future<void> switchMainImage(BuildContext context, bool isDarkMode) async {
    ConfirmationDialog.showWarningDialog(
      context: context,
      title: "تأكيد تبديل الصورة",
      message:
      "سيتم استبدال هذه الصورة على الفور دون الحاجة للعودة إلى زر حفظ التغييرات.\n"
          "الصورة القديمة ستُحذف نهائيًا من جميع الخوادم وقواعد البيانات، ولن يمكن استرجاعها بأي شكل.\n"
          "يرجى التأكد قبل المتابعة، فهذه العملية نهائية.",
      onConfirm: () async {
        try {
          final picker = ImagePicker();
          final XFile? image = await picker.pickImage(
            source: ImageSource.gallery,
            imageQuality: 85,
            maxWidth: 1024,
          );

          if (image == null) return;

          final File imageFile = File(image.path);
          var response = await itemData.switchMainImage(itemId, imageFile);

          if (response['status'] == 'success') {
            await getData(itemId);
            itemControllerImp.viewItem();

            ConfirmationDialog.showSuccessDialog(
              autoClose: false,
              context: context,
              title: "تمت العملية بنجاح",
              message: "تمت عملية تبديل الصورة الرئيسة لهذا المنتج بنجاح",
              onConfirm: () {},
              isDarkMode: isDarkMode,
            );
          } else {
            Get.snackbar(
              'خطأ',
              'فشل في تبديل الصورة',
              backgroundColor: AppColor.dangerColor,
              colorText: Colors.white,
            );
          }
        } catch (e) {
          Get.snackbar(
            'خطأ',
            'حدث خطأ أثناء تبديل الصورة: $e',
            backgroundColor: AppColor.dangerColor,
            colorText: Colors.white,
          );
        }
      },
      isDarkMode: isDarkMode,
    );
  }

  @override
  Future<void> uploadNewImage() async {
    if (localImages.isEmpty) return;

    try {
      var response = await itemData.uploadImage(itemId, localImages);

      if (response['status'] == 'success') {
        await getData(itemId);
        Get.snackbar(
          'نجاح',
          'تم رفع الصور بنجاح',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          "خطأ",
          "فشل في رفع الصور: ${response['message'] ?? 'خطأ غير معروف'}",
          backgroundColor: AppColor.dangerColor,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "خطأ",
        "حدث خطأ أثناء رفع الصور: $e",
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
    }
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 1024,
    );

    if (image != null) {
      localImages.add(image.path);
      update();
    }
  }

  @override
  void toggleEditMode() {
    isEditing = !isEditing;
    if (!isEditing) {
      getData(itemId);
    }
    update();
  }

  @override
  void setActive(bool value) {
    isActive = value;
    if (productDetails?.product != null) {
      productDetails!.product!.itemsActive = value ? 1 : 0;
    }
    update();
  }

  @override
  void setNewProduct(bool value) {
    isNewProduct = value;
    if (productDetails?.product != null) {
      productDetails!.product!.isNew = value ? 1 : 0;
    }
    update();
  }

  @override
  void setFeatured(bool value) {
    isFeatured = value;
    if (productDetails?.product != null) {
      productDetails!.product!.isFeatured = value ? 1 : 0;
    }
    update();
  }

  @override
  void toggleFeatured() {
    isFeatured = !isFeatured;
    if (productDetails?.product != null) {
      productDetails!.product!.isFeatured = isFeatured ? 1 : 0;
    }
    update();
  }

  String _formatColorHex(String hex) {
    if (hex.isEmpty) return '';
    hex = hex.replaceAll("#", "").toUpperCase();
    if (hex.length == 6) {
      return "#$hex";
    }
    if (hex.startsWith("0X")) {
      hex = hex.substring(2);
      if (hex.length == 8) {
        hex = hex.substring(2);
      }
      return "#$hex";
    }
    return hex.startsWith("#") ? hex : "#$hex";
  }

  @override
  void deleteImage(
      int index,
      BuildContext context,
      bool isDarkMode,
      String nameImage,
      ) async {
    ConfirmationDialog.showWarningDialog(
      context: context,
      title: "تأكيد حذف الصورة",
      message:
      "هل أنت متأكد من حذف هذه الصورة؟\n"
          "سيتم حذف الصورة مباشرة من قاعدة البيانات وجميع الأماكن المرتبطة بها، ولن يمكن استرجاعها.\n"
          "هذا الإجراء نهائي ويحدث فور الضغط على زر متابعة",
      onConfirm: () async {
        if (index >= 0 && index < productImages.length) {
          var response = await itemData.deleteImage(nameImage);

          if (response['status'] == 'success') {
            productImages.removeAt(index);
            update();

            ConfirmationDialog.showSuccessDialog(
              context: context,
              title: "تمت العملية بنجاح",
              message: "تم حذف الصورة بشكل آمن وكامل من قواعد البيانات",
              onConfirm: () {},
              isDarkMode: isDarkMode,
            );
          } else {
            Get.snackbar(
              'خطأ',
              'فشل في حذف الصورة',
              backgroundColor: AppColor.dangerColor,
              colorText: Colors.white,
            );
          }
        }
      },
      isDarkMode: isDarkMode,
    );
  }

  @override
  void saveProduct() {
    try {
      if (_validateData()) {
        if (productDetails?.product != null) {
          final product = productDetails!.product!;

          product.itemsNameAr = arabicNameController.text;
          product.itemsNameEn = englishNameController.text;
          product.itemsDescriptionAr = arabicDescriptionController.text;
          product.itemsDescriptionEn = englishDescriptionController.text;
          product.itemBrand = brandController.text;
          product.itemsPrice = priceController.text;
          product.itemsDiscount = int.tryParse(discountController.text) ?? 0;
          product.itemsCount = int.tryParse(stockController.text) ?? 0;
          product.itemsActive = isActive ? 1 : 0;
          product.isNew = isNewProduct ? 1 : 0;

          // حفظ اللون المحدد
          if (selectedColor != null) {
            product.itemsColorName = selectedColor!.colorName;
            product.itemsColorCode = selectedColor!.colorHex;
          }

          // حفظ المقاس المحدد
          if (selectedSize != null) {
            product.itemsSizeName = selectedSize!.sizeName;
          }

          Get.snackbar(
            'تم الحفظ',
            'تم حفظ التغييرات بنجاح',
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );

          toggleEditMode();
        }
      }
    } catch (e) {
      Get.snackbar(
        'خطأ',
        'حدث خطأ أثناء الحفظ: $e',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
    }
  }

  bool _validateData() {
    if (arabicNameController.text.isEmpty) {
      Get.snackbar(
        'خطأ',
        'يرجى إدخال الاسم بالعربية',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
      return false;
    }

    final price = double.tryParse(priceController.text);
    if (price == null || price <= 0) {
      Get.snackbar(
        'خطأ',
        'يرجى إدخال سعر صحيح',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
      return false;
    }

    final discount = int.tryParse(discountController.text);
    if (discount == null || discount < 0 || discount > 100) {
      Get.snackbar(
        'خطأ',
        'نسبة الخصم يجب أن تكون بين 0 و 100',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
      return false;
    }

    final stock = int.tryParse(stockController.text);
    if (stock == null || stock < 0) {
      Get.snackbar(
        'خطأ',
        'يرجى إدخال كمية مخزون صحيحة',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
      return false;
    }

    return true;
  }

  @override
  void deleteProduct() {
    Get.defaultDialog(
      title: 'حذف المنتج',
      titleStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      middleText:
      'هل أنت متأكد من حذف هذا المنتج؟\nلا يمكن التراجع عن هذا الإجراء.',
      middleTextStyle: TextStyle(fontSize: 14),
      textConfirm: 'حذف',
      textCancel: 'إلغاء',
      confirmTextColor: Colors.white,
      buttonColor: AppColor.dangerColor,
      cancelTextColor: AppColor.primaryColor,
      onConfirm: () async {
        try {
          Get.back();
          Get.back();

          Get.snackbar(
            'تم الحذف',
            'تم حذف المنتج بنجاح',
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        } catch (e) {
          Get.snackbar(
            'خطأ',
            'حدث خطأ أثناء الحذف: $e',
            backgroundColor: AppColor.dangerColor,
            colorText: Colors.white,
          );
        }
      },
    );
  }

  String get itemId => productDetails?.product?.itemsId?.toString() ?? '0';
  String get categoryNameAr => productDetails?.product?.categoriesNameAr ?? '';
  String get categoryNameEn => productDetails?.product?.categoriesNameEn ?? '';
  String get reviewCount => productDetails?.product?.itemReviewCount?.toString() ?? '0';
  String get creationDate => productDetails?.product?.itemsCreateat ?? '';
  int get rating => productDetails?.ratingAsInt ?? 0;
}