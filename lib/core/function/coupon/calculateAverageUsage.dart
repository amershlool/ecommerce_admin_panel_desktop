import 'package:adminluxeaura/data/model/coupon_model.dart';

double calculateAverageUsage(List<CouponModel> coupons) {
  if (coupons.isEmpty) return 0;


  final totalUsagePercentage = coupons.fold<double>(
    0.0,
        (sum, c) {
      if (c.couponCount == 0) return sum;
      return sum + (c.couponUsedCount / c.couponCount) * 100;
    },
  );
  final average = totalUsagePercentage / coupons.length;


  return double.parse(average.toStringAsFixed(2));
}
