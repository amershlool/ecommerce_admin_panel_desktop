import 'package:adminluxeaura/core/class/crud.dart';
import 'package:adminluxeaura/linkapi.dart';

class UsersData {
  Crud crud;

  UsersData(this.crud);

  addUsersData(String nameCoupon, String countCoupon, String discountCoupon, String expireDateCoupon,) async {
    var response = await crud.postData(AppLink.addCoupon, {
      "coupon_name": nameCoupon,
      "coupon_count": countCoupon,
      "coupon_discount": discountCoupon,
      "coupon_expiredate": expireDateCoupon,
    });
    return response.fold((l) => l, (r) => r);
  }
  viewUsersData()async{
    var response = await crud.postData(AppLink.viewUsers, {});
    return response.fold((l) => l, (r) => r);

  }
  deleteUsersData(String couponId)async{
    var response = await crud.postData(AppLink.deleteCoupon, {
      "coupon_id":couponId
    });
    return response.fold((l) => l, (r) => r);

  }
}
