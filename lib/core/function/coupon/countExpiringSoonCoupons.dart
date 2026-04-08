import 'package:adminluxeaura/data/model/coupon_model.dart';

int countExpiringSoonCoupons(List<CouponModel> coupons) {
  final now = DateTime.now();

  return coupons.where((c) {
    // أولًا نتأكد أن الكوبون لم ينته بعد
    final isExpired = c.couponExpireDate.isBefore(now) || c.couponUsedCount >= c.couponCount;
    if (isExpired) return false;

    // عدد الأيام المتبقية
    final daysRemaining = c.couponExpireDate.difference(now).inDays;

    // عدد الاستخدامات المتبقية
    final usageRemaining = c.couponCount - c.couponUsedCount;

    // الشرط: قريبة من الانتهاء إذا الأيام <= 5 أو الاستخدامات المتبقية <= 5
    return daysRemaining <= 5 || usageRemaining <= 5;
  }).length;
}
