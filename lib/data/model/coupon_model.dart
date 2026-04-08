class CouponModel {
  final int couponId;
  final String couponName;
  final int couponCount;
  final int couponUsedCount;
  final int couponDiscount;
  final DateTime couponExpireDate;

  CouponModel({
    required this.couponId,
    required this.couponName,
    required this.couponCount,
    required this.couponUsedCount,
    required this.couponDiscount,
    required this.couponExpireDate,
  });

  factory CouponModel.fromJson(Map<String, dynamic> json) {
    return CouponModel(
      couponId: json['coupon_id'],
      couponName: json['coupon_name'] ?? '',
      couponCount: json['coupon_count'],
      couponUsedCount: json['coupon_used_count'],
      couponDiscount: json['coupon_discount'],
      couponExpireDate: DateTime.parse(json['coupon_expiredate']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'coupon_id': couponId,
      'coupon_name': couponName,
      'coupon_count': couponCount,
      'coupon_used_count': couponUsedCount,
      'coupon_discount': couponDiscount,
      'coupon_expiredate': couponExpireDate.toIso8601String(),
    };
  }
  // ================== HELPERS ==================

  int get remainingCount => couponCount - couponUsedCount;

  bool get isExpired => couponExpireDate.isBefore(DateTime.now());
  bool get isExpiringSoon {
    if (isExpired) return false;
    final daysRemaining = couponExpireDate.difference(DateTime.now()).inDays;
    final usageRemaining = couponCount - couponUsedCount;
    return daysRemaining <= 5 || usageRemaining <= 5;
  }
  double get usagePercentage =>
      couponCount == 0 ? 0 : (couponUsedCount / couponCount) * 100;
  bool get isActive {
    final now = DateTime.now();

    final bool isExpired = couponExpireDate.isBefore(now);
    final bool isUsageExceeded = couponUsedCount >= couponCount;

    return !isExpired && !isUsageExceeded;
  }
  //-----------------------FILTERED
  // الكوبون منتهي
  bool get isExpiredFiltered => couponExpireDate.isBefore(DateTime.now()) || couponUsedCount >= couponCount;

  // الكوبون قريب من الانتهاء
  bool get isExpiringSoonFiltered {
    if (isExpiredFiltered) return false;

    final daysRemaining = couponExpireDate.difference(DateTime.now()).inDays;
    final usageRemaining = remainingCount;

    return daysRemaining <= 5 || usageRemaining <= 5;
  }




}
