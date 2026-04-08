import 'package:adminluxeaura/controller/add_item_controller.dart';
import 'package:adminluxeaura/controller/categories_controller.dart';
import 'package:adminluxeaura/controller/coupon_controller.dart';
import 'package:adminluxeaura/controller/home_controller.dart';
import 'package:adminluxeaura/controller/item_controller.dart';
import 'package:adminluxeaura/controller/marketing_controller.dart';
import 'package:adminluxeaura/controller/orders_controller.dart';
import 'package:adminluxeaura/controller/product_details_controller.dart';
import 'package:adminluxeaura/controller/users_controller.dart';
import 'package:adminluxeaura/core/class/crud.dart';
import 'package:get/get.dart';

class InitialBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(Crud());
    Get.put(CouponControllerImp());
    Get.put(MarketingControllerImp());

    Get.put(ItemControllerImp());
    Get.put(AddItemControllerImp());

    Get.put(ProductDetailsControllerImp());
    Get.put(UsersManagementControllerImp());
    Get.put(CategoriesController());
    Get.put(OrdersController());
    Get.put(HomeControllerImp());
    // Get.put(ViewAllOrdersControllerImp());
    // Get.put(ViewAwaitApproveControllerImp());
    // Get.put(ViewProgressOrdersControllerImp());
    // Get.put(ViewTheWayOrdersControllerImp());
    // Get.put(ViewHistoryOrdersControllerImp());
    // Get.put(ViewOrderDetailsControllerImp());
    // Get.put(OffersControllerImp());
    // Get.put(FeaturedProductsControllerImp());
    // Get.put(PaymentMethodeViewControllerImp());
    // Get.put(PaymentMethodeAddControllerImp());
  }
}
