import 'package:adminluxeaura/data/model/coupon_model.dart';

double calculateAverageDiscount(List<CouponModel> coupons) {
  if (coupons.isEmpty) return 0;


  final totalDiscount = coupons.fold(
    0,
        (sum, c) => sum + c.couponDiscount,
  );

  final average = totalDiscount / coupons.length;

  return double.parse(average.toStringAsFixed(2));
}
