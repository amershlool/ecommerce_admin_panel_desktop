import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/viewCouponDialog/build_filters_view_coupon.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildHeaderContentAreaViewCoupon extends StatelessWidget {
  final bool isDarkMode;

  final String valueTypeDropdownButton;

  final String valueSortByDropdownButton;

  final void Function(String?)? onChangedValueType;

  final void Function(String?)? onChangedValueSortBy;

  const BuildHeaderContentAreaViewCoupon({
    super.key,
    required this.isDarkMode,
    required this.valueTypeDropdownButton,
    required this.valueSortByDropdownButton,
    required this.onChangedValueType,
    required this.onChangedValueSortBy,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        gradient: AppColor.headerGradient(isDarkMode: isDarkMode),
        border: Border(
          bottom: BorderSide(
            color: isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'مركز إدارة الكوبونات',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: isDarkMode ? Colors.white : AppColor.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'إدارة وتتبع جميع كوبونات التخفيض',
                  style: TextStyle(
                    fontSize: 13,
                    color: isDarkMode ? Colors.grey[400] : AppColor.darkGray,
                  ),
                ),
              ],
            ),
          ),
          // Filters
          BuildFiltersViewCoupon(
            isDarkMode: isDarkMode,
            valueTypeDropdownButton: valueTypeDropdownButton,
            valueSortByDropdownButton: valueSortByDropdownButton,
            onChangedValueType: onChangedValueType,
            onChangedValueSortBy: onChangedValueSortBy,
          ),
          const SizedBox(width: 16),

          IconButton(
            onPressed: () {
              Get.back();
            },
            icon: const Icon(Icons.close_rounded, size: 22),
            style: IconButton.styleFrom(
              backgroundColor: isDarkMode
                  ? Colors.white.withValues(alpha: 0.1)
                  : AppColor.coldOrange2.withValues(alpha: 0.2),
              padding: const EdgeInsets.all(8),
            ),
          ),
        ],
      ),
    );
  }
}
