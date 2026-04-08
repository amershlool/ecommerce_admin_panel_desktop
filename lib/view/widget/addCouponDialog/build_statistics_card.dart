import 'package:flutter/material.dart';
import 'package:adminluxeaura/core/constant/color.dart';

class BuildStatisticsCard extends StatelessWidget {
  final bool isDarkMode;
  final String discountValue;
  final String usageCount;
  final String daysRemaining;

  const BuildStatisticsCard({
    super.key,
    required this.isDarkMode,
    required this.discountValue,
    required this.usageCount,
    required this.daysRemaining,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDarkMode ? Color(0xFF2A2A3A) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: isDarkMode
                ? Colors.black.withOpacity(0.3)
                : AppColor.primaryColor.withOpacity(0.08),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
        border: Border.all(
          color: isDarkMode
              ? Colors.grey[800]!
              : Colors.grey[100]!,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Row(
            children: [
              Icon(
                Icons.analytics_outlined,
                color: AppColor.primaryColor,
                size: 24,
              ),
              SizedBox(width: 12),
              Text(
                'إحصائيات الكوبون',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: isDarkMode ? Colors.white : AppColor.black,
                ),
              ),
            ],
          ),

          SizedBox(height: 8),

          // Subtitle
          Text(
            'ملخص سريع للمعلومات الأساسية',
            style: TextStyle(
              fontSize: 13,
              color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
            ),
          ),

          SizedBox(height: 24),

          // Statistics Grid - 3 columns
          Row(
            children: [
              // Discount
              Expanded(
                child: _buildStatItem(
                  title: 'الخصم',
                  value: '$discountValue%',
                  icon: Icons.percent_rounded,
                  color: AppColor.primaryColor,
                ),
              ),

              SizedBox(width: 16),

              // Usage
              Expanded(
                child: _buildStatItem(
                  title: 'الاستخدامات',
                  value: usageCount,
                  icon: Icons.repeat_rounded,
                  color: AppColor.secondaryColor,
                ),
              ),

              SizedBox(width: 16),

              // Days Remaining (wider card)
              Expanded(
                child: _buildDaysRemainingItem(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode ? color.withOpacity(0.1) : color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // Icon Circle
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                icon,
                color: color,
                size: 22,
              ),
            ),
          ),

          SizedBox(height: 12),

          // Title
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
            ),
          ),

          SizedBox(height: 6),

          // Value
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: color,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDaysRemainingItem() {
    bool isExpiringSoon = int.tryParse(daysRemaining) != null &&
        int.parse(daysRemaining) < 10;

    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isExpiringSoon
              ? [
            AppColor.accentColor.withOpacity(isDarkMode ? 0.15 : 0.1),
            AppColor.hotRed.withOpacity(isDarkMode ? 0.05 : 0.05),
          ]
              : [
            AppColor.primaryColor.withOpacity(isDarkMode ? 0.1 : 0.08),
            AppColor.secondaryColor.withOpacity(isDarkMode ? 0.05 : 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isExpiringSoon
              ? AppColor.accentColor.withOpacity(0.3)
              : isDarkMode ? Colors.grey[700]! : Colors.grey[200]!,
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          // Icon
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: isExpiringSoon
                  ? AppColor.accentColor.withOpacity(0.2)
                  : AppColor.primaryColor.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                isExpiringSoon ? Icons.timer_off_rounded : Icons.timer_rounded,
                color: isExpiringSoon ? AppColor.accentColor : AppColor.primaryColor,
                size: 22,
              ),
            ),
          ),

          SizedBox(height: 12),

          // Title
          Text(
            'الأيام المتبقية',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
            ),
          ),

          SizedBox(height: 6),

          // Value with large display
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                daysRemaining,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: isExpiringSoon ? AppColor.accentColor : AppColor.primaryColor,
                  height: 1,
                ),
              ),
              SizedBox(width: 4),
              Text(
                'يوم',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isExpiringSoon ? AppColor.accentColor : AppColor.primaryColor,
                ),
              ),
            ],
          ),

          // Warning message if expiring soon
          if (isExpiringSoon) ...[
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColor.accentColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    size: 12,
                    color: AppColor.accentColor,
                  ),
                  SizedBox(width: 4),
                  Text(
                    int.parse(daysRemaining) < 3
                        ? 'ينتهي قريباً!'
                        : 'ينتهي خلال $daysRemaining أيام',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColor.accentColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}