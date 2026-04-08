import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/datasource/remote/item_data.dart';
import 'package:adminluxeaura/data/model/item_model.dart';
import 'package:adminluxeaura/view/widget/admin_password_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class ItemController extends GetxController{
  viewItem();
  handleMenuAction(String action ,String itemId) ;
    onEdit();
    onRemove(String itemId);
    onToggleStatus();
    onViewDetails();
    onDuplicate();

}
 class ItemControllerImp extends ItemController{
  ItemData itemData = ItemData(Get.find());
  List<ProductModel> data = [];
  // ===== [Filtered] =====

  List<ProductModel> get availableProducts =>
      data.where((p) => p.itemsCount > 0).toList();

  List<ProductModel> get lowStockProducts =>
      data.where((p) => p.itemsCount > 0 && p.itemsCount < 10).toList();

  List<ProductModel> get outOfStockProducts =>
      data.where((p) => p.itemsCount == 0).toList();

  List<ProductModel> get featuredProducts =>
      data.where((p) => p.rating >= 4).toList();

  List<ProductModel> get inactiveProducts =>
      data.where((p) => p.itemsActive == 0).toList();

  // =================================

  @override
  void onInit() {
    super.onInit();
    viewItem() ;
    update();
  }
  @override
  viewItem() async{
    data.clear();
    availableProducts.clear();
    lowStockProducts.clear();
    inactiveProducts.clear();
    featuredProducts.clear();
    outOfStockProducts.clear();
    var response = await  itemData.viewItemData();
    if (response['status'] == "success") {
      List listDataItemResponse = response['data'];
      data.addAll(listDataItemResponse.map((e) => ProductModel.fromJson(e)));
    }
    update();

  }

  @override
  @override
  handleMenuAction(String action, String itemId) {
    switch (action) {
      case 'view':
        onViewDetails();
        break;
      case 'edit':
        onEdit();
        break;
      case 'delete':
        onRemove(itemId);
        break;
      case 'status':
        onToggleStatus();
        break;
      case 'duplicate':
        onDuplicate();
        break;
    }
  }

  @override
  onDuplicate() {
    // TODO: implement onDuplicate
    throw UnimplementedError();
  }

  @override
  onEdit() {
    // TODO: implement onEdit
    throw UnimplementedError();
  }

  @override
  @override
  onRemove(String itemId) async {
    // عرض ديالوغ طلب كلمة مرور الأدمن
    Get.dialog(
      AdminPasswordDialog(
        onSuccess: () async {
          // بعد التحقق من كلمة المرور بنجاح، تنفيذ الحذف
          await _performDelete(itemId);
        },
        isDarkMode: Get.isDarkMode,
      ),
    );
  }
  Future<void> _performDelete(String itemId) async {
    try {
      var response = await itemData.removeItemData(itemId);

      if (response['status'] == "success") {
        // إزالة العنصر من القائمة المحلية
        data.removeWhere((item) => item.itemsId == itemId);
        viewItem();
        update();

        Get.snackbar(
          'نجاح',
          'تم حذف العنصر بنجاح',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        Get.snackbar(
          'خطأ',
          response['message'] ?? 'فشل في حذف العنصر',
          backgroundColor: AppColor.dangerColor,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        'خطأ',
        'حدث خطأ أثناء الحذف: $e',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }


  @override
  onToggleStatus() {
    // TODO: implement onToggleStatus
    throw UnimplementedError();
  }

  @override
  onViewDetails() {
    // TODO: implement onViewDetails
    throw UnimplementedError();
  }
}
