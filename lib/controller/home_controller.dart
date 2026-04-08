import 'package:adminluxeaura/controller/add_item_controller.dart';
import 'package:adminluxeaura/controller/categories_controller.dart';
import 'package:adminluxeaura/controller/coupon_controller.dart';
import 'package:adminluxeaura/controller/item_controller.dart';
import 'package:adminluxeaura/controller/marketing_controller.dart';
import 'package:adminluxeaura/controller/orders_controller.dart';
import 'package:adminluxeaura/controller/product_details_controller.dart';
import 'package:adminluxeaura/controller/users_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
abstract class HomeController extends GetxController{
  void refreshAllControllers();
  void toggleDarkMode();
}
class HomeControllerImp extends HomeController {
  bool isDarkMode = false;

  // Controllers
  AddItemControllerImp addItemControllerImp = Get.find();
  CategoriesController categoriesController = Get.find();
  CouponControllerImp couponControllerImp = Get.find();
  ItemControllerImp itemControllerImp = Get.find();
  OrdersController ordersController = Get.find();
  MarketingControllerImp marketingControllerImp = Get.find();
  ProductDetailsControllerImp productDetailsControllerImp = Get.find();
  UsersManagementControllerImp usersManagementControllerImp = Get.find();
  int _currentTabIndex = 0;

  int get currentTabIndex => _currentTabIndex;

  void changeTab(int index) {
    _currentTabIndex = index;
    update();
  }

  @override
  void refreshAllControllers() async {

    try {
        // 1. تحديث بيانات العناصر
        itemControllerImp.viewItem();

        // 2. تحديث الفئات
        categoriesController.fetchCategories(showLoading: false);

        // 3. تحديث الكوبونات
        couponControllerImp.viewCoupon();

        // 4. تحديث الطلبات
        ordersController.refreshData();

        // 5. تحديث المستخدمين
        usersManagementControllerImp.getData();

      // 6. إعادة تهيئة  (الألوان والمقاسات)
      addItemControllerImp.refreshAllData();
      marketingControllerImp.viewMarketing();

      update();

      Get.snackbar(
        '✅ تم التحديث',
        'تم تحديث جميع البيانات بنجاح',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
        snackPosition: SnackPosition.BOTTOM,
      );


    } catch (e) {
      Get.snackbar(
        '❌ خطأ',
        'حدث خطأ أثناء التحديث: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: Duration(seconds: 3),
      );
    }
  }

  @override
  void toggleDarkMode() {
    isDarkMode = !isDarkMode;
    update();
  }
}