import 'package:adminluxeaura/core/class/crud.dart';
import 'package:adminluxeaura/linkapi.dart';

class OrdersData {
  Crud crud;

  OrdersData(this.crud);

  // جلب كل الطلبات
  Future<dynamic> viewOrdersData() async {
    var response = await crud.postData(AppLink.ordersView, {});
    return response.fold((l) => l, (r) => r);
  }

  // جلب تفاصيل طلب معين
  Future<dynamic> viewOrderDetailsData(String orderId) async {
    var response = await crud.postData(AppLink.ordersViewDetails, {
      "orders_id": orderId,
    });
    return response.fold((l) => l, (r) => r);
  }

  // الموافقة على الطلب
  approvedOrderStatus(String orderId) async {
    var response = await crud.postData(AppLink.approvedOrder, {
      "orderId": orderId,
    });
    return response.fold((l) => l, (r) => r);
  }
  cancelledOrderStatus(String orderId) async {
    var response = await crud.postData(AppLink.cancelledOrder, {
      "orderId": orderId,
    });
    return response.fold((l) => l, (r) => r);
  }
  deliveredOrderStatus(String orderId) async {
    var response = await crud.postData(AppLink.deliveredOrder, {
      "orderId": orderId,
    });
    return response.fold((l) => l, (r) => r);
  }
  onTheWayOrderStatus(String orderId) async {
    var response = await crud.postData(AppLink.onTheWayOrder, {
      "orderId": orderId,
    });
    return response.fold((l) => l, (r) => r);
  }

}