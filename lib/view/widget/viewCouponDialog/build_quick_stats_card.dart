import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/viewCouponDialog/build_quick_stat_row_view_coupon.dart';
import 'package:flutter/material.dart';

class BuildQuickStatsCard extends StatelessWidget {
  final bool isDarkMode ;
  final String averageDiscount ;
  final String averageUsage ;
  final String daysRemaining ;
  const BuildQuickStatsCard({super.key, required this.isDarkMode, required this.averageDiscount, required this.averageUsage,required this.daysRemaining});

  @override
  Widget build(BuildContext context) {
   return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode
            ? Colors.black.withOpacity(0.3)
            : AppColor.background2,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDarkMode
              ? Colors.grey[800]!
              : Colors.grey[200]!,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'معلومات سريعة',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDarkMode ? Colors.white : AppColor.black,
            ),
          ),
          const SizedBox(height: 12),
          BuildQuickStatRowViewCoupon(
            label: 'متوسط الخصم',
            value: averageDiscount, isDarkMode: isDarkMode,
          ),
          const SizedBox(height: 8),
          BuildQuickStatRowViewCoupon(
            label: 'متوسط الاستخدام',
            value: averageUsage, isDarkMode: isDarkMode,
          ),
          const SizedBox(height: 8),
          BuildQuickStatRowViewCoupon(
            label: 'كوبونات قريبة الانتهاء',
            value: daysRemaining, isDarkMode: isDarkMode,
          ),
        ],
      ),
    );
  }
}
