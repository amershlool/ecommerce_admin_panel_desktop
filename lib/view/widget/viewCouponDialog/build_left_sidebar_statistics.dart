import 'package:adminluxeaura/view/widget/viewCouponDialog/build_sidebar_header_view_coupon.dart';
import 'package:adminluxeaura/view/widget/viewCouponDialog/build_statistics_content_view_coupun.dart';
import 'package:flutter/material.dart';

class BuildLeftSidebarStatistics extends StatelessWidget {
  final bool isDarkMode;

  final String totalCoupons;
  final String totalActiveCoupons;
  final String totalUses;
  final String totalExpiredCoupons;
  final String averageDiscount;
  final String averageUsage;
  final String daysRemaining;

  const BuildLeftSidebarStatistics(
      {super.key, required this.isDarkMode, required this.totalCoupons, required this.totalActiveCoupons, required this.totalUses, required this.totalExpiredCoupons, required this.averageDiscount, required this.averageUsage, required this.daysRemaining});

  @override
  Widget build(BuildContext context) {

    return Container(
      width: 250,
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          bottomLeft: Radius.circular(20),
        ),
        border: Border(
          right: BorderSide(
            color: isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
            width: 1,
          ),
        ),
      ),
      child: Column(
        children: [
          // Sidebar Header
          BuildSidebarHeaderViewCoupon(isDarkMode: isDarkMode),
          // Statistics Content
          BuildStatisticsContentViewCoupon(
              totalCoupons: totalCoupons,
              totalActiveCoupons: totalActiveCoupons,
              totalUses: totalUses,
              totalExpiredCoupons: totalExpiredCoupons,
              isDarkMode: isDarkMode,
              averageDiscount: averageDiscount,
              averageUsage: averageUsage,
              daysRemaining: daysRemaining)
        ],
      ),
    );
  }
}
