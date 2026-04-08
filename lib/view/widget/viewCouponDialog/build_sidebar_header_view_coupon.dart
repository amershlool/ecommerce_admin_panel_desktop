import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildSidebarHeaderViewCoupon extends StatelessWidget {
  final bool isDarkMode ;
  const BuildSidebarHeaderViewCoupon({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColor.primaryColor.withValues(alpha: 0.1),
            AppColor.secondaryColor.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border(
          bottom: BorderSide(
            color: isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColor.primaryColor,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.analytics_rounded,
                color: Colors.white,
                size: 22
            ),
          ),
          const SizedBox(width: 12),
          Text(
            'إحصائيات الكوبونات',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: isDarkMode ? Colors.white : AppColor.black,
            ),
          ),
        ],
      ),
    );
  }
}
