import 'package:adminluxeaura/data/model/coupon_model.dart';

int countExpiredCoupons(List<CouponModel> coupons) {
  final now = DateTime.now();

  return coupons.where((c) =>
  c.couponExpireDate.isBefore(now) || c.couponUsedCount >= c.couponCount
  ).length;
}
