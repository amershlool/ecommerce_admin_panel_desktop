import 'package:adminluxeaura/data/model/coupon_model.dart' show CouponModel;

int getTotalCouponUsages(List<CouponModel> coupons) {
  return coupons.fold(
    0,
        (total, coupon) => total + coupon.couponUsedCount,
  );
}
