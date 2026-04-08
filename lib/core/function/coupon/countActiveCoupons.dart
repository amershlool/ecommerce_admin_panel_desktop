import 'package:adminluxeaura/data/model/coupon_model.dart';

int countActiveCoupons(List<CouponModel> coupons) {
  return coupons.where((c) => c.isActive).length;
}
