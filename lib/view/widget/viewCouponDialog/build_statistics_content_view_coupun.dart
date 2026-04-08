import 'package:adminluxeaura/controller/coupon_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/viewCouponDialog/build_button_add_coupon.dart';
import 'package:adminluxeaura/view/widget/viewCouponDialog/build_quick_stats_card.dart';
import 'package:adminluxeaura/view/widget/viewCouponDialog/build_sidebar_stat_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildStatisticsContentViewCoupon extends StatelessWidget {
  final String totalCoupons;

  final String totalActiveCoupons;

  final String totalUses;

  final String totalExpiredCoupons;
  final String averageDiscount;
  final String averageUsage;
  final String daysRemaining;

  final bool isDarkMode;

  const BuildStatisticsContentViewCoupon({
    super.key,
    required this.totalCoupons,
    required this.totalActiveCoupons,
    required this.totalUses,
    required this.totalExpiredCoupons,
    required this.isDarkMode,
    required this.averageDiscount,
    required this.averageUsage,
    required this.daysRemaining,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            // Total Coupons
            BuildSidebarStatItem(
              icon: Icons.local_offer_rounded,
              title: 'إجمالي الكوبونات',
              value: totalCoupons,
              color: AppColor.primaryColor,
              subtitle: 'كوبون',
              isDarkMode: isDarkMode,
            ),

            const SizedBox(height: 16),

            // Active Coupons
            BuildSidebarStatItem(
              icon: Icons.check_circle_rounded,
              title: 'كوبونات نشطة',
              value: totalActiveCoupons,
              color: AppColor.secondaryColor,
              subtitle: 'كوبون',
              isDarkMode: isDarkMode,
            ),

            const SizedBox(height: 16),

            // Total Usage
            BuildSidebarStatItem(
              icon: Icons.people_alt_rounded,
              title: 'إجمالي الاستخدامات',
              value: totalUses,
              color: AppColor.accentColor,
              subtitle: 'استخدام',
              isDarkMode: isDarkMode,
            ),

            const SizedBox(height: 16),

            // Expired Coupons
            BuildSidebarStatItem(
              icon: Icons.block_rounded,
              title: 'كوبونات منتهية',
              value: totalExpiredCoupons,
              color: AppColor.dangerColor,
              subtitle: 'كوبون',
              isDarkMode: isDarkMode,
            ),

            const SizedBox(height: 24),

            // Quick Stats Card
            BuildQuickStatsCard(
              isDarkMode: isDarkMode,
              averageDiscount: averageDiscount,
              averageUsage: averageUsage,
              daysRemaining: daysRemaining,
            ),
            const SizedBox(height: 24),

            // Add Coupon Button
            BuildButtonAddCoupon(isDarkMode: isDarkMode),
          ],
        ),
      ),
    );
  }
}
