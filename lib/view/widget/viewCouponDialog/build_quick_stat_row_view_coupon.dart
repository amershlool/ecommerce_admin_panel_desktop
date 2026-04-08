import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildQuickStatRowViewCoupon extends StatelessWidget {
  final String label;
  final String value;
  final bool isDarkMode ;

  const BuildQuickStatRowViewCoupon({super.key, required this.label, required this.value, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: isDarkMode ? Colors.grey[400] : AppColor.grey,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppColor.primaryColor,
          ),
        ),
      ],
    );
  }
}
