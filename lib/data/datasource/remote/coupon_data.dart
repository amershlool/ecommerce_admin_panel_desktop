import 'package:adminluxeaura/core/class/crud.dart';
import 'package:adminluxeaura/linkapi.dart';

class CouponData {
  Crud crud;

  CouponData(this.crud);

  addCouponData(String nameCoupon, String countCoupon, String discountCoupon, String expireDateCoupon,) async {
    var response = await crud.postData(AppLink.addCoupon, {
      "coupon_name": nameCoupon,
      "coupon_count": countCoupon,
      "coupon_discount": discountCoupon,
      "coupon_expiredate": expireDateCoupon,
    });
    return response.fold((l) => l, (r) => r);
  }
  viewCouponData()async{
    var response = await crud.postData(AppLink.viewCoupon, {});
    return response.fold((l) => l, (r) => r);

  }
  deleteCouponData(String couponId)async{
    var response = await crud.postData(AppLink.deleteCoupon, {
      "coupon_id":couponId
    });
    return response.fold((l) => l, (r) => r);

  }
}
