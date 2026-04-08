import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BuildContentCardViewCoupon extends StatelessWidget {
  final String nameCoupon;

  final bool isDarkMode;

  final String usedCount;

  final String totalCountOneCoupon;

  final String remainingCount;

  final double usagePercentage;

  final DateTime expireDate;

  final bool isExpired;

  final bool isExpiringSoon;

  final String daysRemaining;

  final void Function()? onPressedEdite;

  final void Function()? onPressedDelete;

  const BuildContentCardViewCoupon({
    super.key,
    required this.nameCoupon,
    required this.isDarkMode,
    required this.usedCount,
    required this.totalCountOneCoupon,
    required this.remainingCount,
    required this.usagePercentage,
    required this.expireDate,
    required this.isExpired,
    required this.isExpiringSoon,
    required this.daysRemaining,
    required this.onPressedEdite,
    required this.onPressedDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Name
          Text(
            nameCoupon,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: isDarkMode ? Colors.white : AppColor.black,
            ),
          ),

          const SizedBox(height: 8),

          // Usage Stats
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'المستخدمين',
                      style: TextStyle(
                        fontSize: 11,
                        color: isDarkMode ? Colors.grey[400] : AppColor.grey,
                      ),
                    ),
                    Text(
                      '$usedCount/$totalCountOneCoupon',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColor.secondaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'المتبقي',
                      style: TextStyle(
                        fontSize: 11,
                        color: isDarkMode ? Colors.grey[400] : AppColor.grey,
                      ),
                    ),
                    Text(
                      remainingCount,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColor.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Progress Bar
          LinearProgressIndicator(
            value: usagePercentage / 100,
            backgroundColor: isDarkMode ? Colors.grey[800] : Colors.grey[200],
            color: usagePercentage > 80
                ? AppColor.secondaryColor
                : usagePercentage > 50
                ? AppColor.accentColor
                : AppColor.primaryColor,
            borderRadius: BorderRadius.circular(4),
            minHeight: 5,
          ),

          const SizedBox(height: 6),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${usagePercentage.round()}%',
                style: TextStyle(
                  fontSize: 11,
                  color: isDarkMode ? Colors.grey[400] : AppColor.grey,
                ),
              ),
              Text(
                DateFormat('dd/MM').format(expireDate),
                style: TextStyle(
                  fontSize: 11,
                  color: isDarkMode ? Colors.grey[400] : AppColor.grey,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Days Remaining
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: isExpired
                  ? AppColor.dangerColor.withValues(alpha: 0.2)
                  : isExpiringSoon
                  ? AppColor.accentColor.withValues(alpha: 0.2)
                  : AppColor.primaryColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isExpired ? Icons.timer_off_rounded : Icons.timer_rounded,
                  size: 12,
                  color: isExpired
                      ? AppColor.dangerColor
                      : isExpiringSoon
                      ? AppColor.accentColor
                      : AppColor.primaryColor,
                ),
                const SizedBox(width: 6),
                Text(
                  isExpired ? 'انتهى' : '$daysRemaining يوم',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isExpired
                        ? AppColor.dangerColor
                        : isExpiringSoon
                        ? AppColor.accentColor
                        : AppColor.primaryColor,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: IconButton(
                  onPressed: onPressedEdite,
                  icon: const Icon(Icons.edit_rounded, size: 16),
                  style: IconButton.styleFrom(
                    backgroundColor: isDarkMode
                        ? Colors.grey[800]
                        : AppColor.background2,
                    padding: const EdgeInsets.all(6),
                    minimumSize: Size.zero,
                  ),
                  tooltip: 'تعديل',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: IconButton(
                  onPressed: onPressedDelete,
                  icon: const Icon(
                    Icons.delete_rounded,
                    size: 16,
                    color: AppColor.dangerColor,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: isDarkMode
                        ? Colors.grey[800]
                        : AppColor.background2,
                    padding: const EdgeInsets.all(6),
                    minimumSize: Size.zero,
                  ),
                  tooltip: 'حذف',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
