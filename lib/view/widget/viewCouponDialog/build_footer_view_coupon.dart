import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/coupon_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildFooterViewCoupon extends StatelessWidget {
  final bool isDarkMode;

  final String totalAllCoupons;

  final String filteredCoupons;

  const BuildFooterViewCoupon({
    super.key,
    required this.isDarkMode,
    required this.totalAllCoupons,
    required this.filteredCoupons,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1A1A1A) : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
            width: 1,
          ),
        ),
        borderRadius: const BorderRadius.only(bottomRight: Radius.circular(20)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            'عرض $filteredCoupons من $totalAllCoupons  كوبون',
            style: TextStyle(
              fontSize: 13,
              color: isDarkMode ? Colors.grey[400] : AppColor.grey,
            ),
          ),
          // TextButton(onPressed: () => Get.back(), child: const Text('إغلاق')),
        ],
      ),
    );
  }
}
