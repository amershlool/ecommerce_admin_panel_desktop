import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/viewCouponDialog/Build_content_card_view_coupon.dart';
import 'package:adminluxeaura/view/widget/viewCouponDialog/build_header_card_view_coupon.dart';
import 'package:flutter/material.dart';

class BuildViewCouponCard extends StatelessWidget {
  final String daysRemaining;
  final String usagePercentage;
  final bool isExpired;
  final bool isExpiringSoon;
  final String remainingCount;
  final bool isDarkMode;
  final String discount;
  final String nameCoupon;
  final void Function()? onPressedEdite;
  final void Function()? onPressedDelete ;
  final String usedCount;
  final String totalCountOneCoupon;
  final DateTime expireDate ;

  const BuildViewCouponCard({
    super.key,
    required this.daysRemaining,
    required this.usagePercentage,
    required this.isExpired,
    required this.isExpiringSoon,
    required this.remainingCount,
    required this.isDarkMode,
    required this.discount,
    required this.nameCoupon,
    required this.onPressedEdite,
    required this.usedCount,
    required this.totalCountOneCoupon,
    required this.onPressedDelete, required this.expireDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: isDarkMode
                ? Colors.black.withValues(alpha: 0.2)
                : Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
        border: Border.all(
          color: isExpired
              ? AppColor.dangerColor.withValues(alpha: 0.3)
              : isExpiringSoon
              ? AppColor.accentColor.withValues(alpha: 0.3)
              : isDarkMode
              ? Colors.grey[800]!
              : Colors.grey[200]!,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Coupon Header
          BuildHeaderCardViewCoupon(
            isExpired: isExpired,
            isExpiringSoon: isExpiringSoon,
            discount: discount,
          ),
          // Coupon Content
          BuildContentCardViewCoupon(
            nameCoupon: nameCoupon,
            isDarkMode: isDarkMode,
            usedCount: usedCount,
            totalCountOneCoupon: totalCountOneCoupon,
            remainingCount: remainingCount,
            usagePercentage: double.parse(usagePercentage),
            expireDate: expireDate,
            isExpired: isExpired,
            isExpiringSoon: isExpiringSoon,
            daysRemaining: daysRemaining,
            onPressedEdite: onPressedEdite,
            onPressedDelete: onPressedDelete,
          ),
        ],
      ),
    );
  }
}
