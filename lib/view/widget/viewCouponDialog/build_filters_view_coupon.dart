import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildFiltersViewCoupon extends StatelessWidget {
  final bool isDarkMode;
  final String valueTypeDropdownButton ;
  final String  valueSortByDropdownButton ;
  final void Function(String?)? onChangedValueType;
  final void Function(String?)? onChangedValueSortBy;
  const BuildFiltersViewCoupon({super.key, required this.isDarkMode, required this.valueTypeDropdownButton, required this.valueSortByDropdownButton,required this.onChangedValueType,required this.onChangedValueSortBy});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          height: 40,
          decoration: BoxDecoration(
            color: isDarkMode ? Colors.grey[900] : AppColor.background2,
            borderRadius: BorderRadius.circular(10),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: valueTypeDropdownButton,
              icon: const Icon(Icons.filter_list_rounded, size: 18),
              style: TextStyle(
                fontSize: 13,
                color: isDarkMode ? Colors.white : AppColor.black,
              ),
              dropdownColor: isDarkMode
                  ? const Color(0xFF2A2A2A)
                  : Colors.white,
              items: const [
                DropdownMenuItem(value: 'all', child: Text('الكل')),
                DropdownMenuItem(value: 'active', child: Text('نشطة')),
                DropdownMenuItem(value: 'expired', child: Text('منتهية')),
                DropdownMenuItem(value: 'soon', child: Text('قريبة')),
              ],
              onChanged: onChangedValueType,
            ),
          ),
        ),

        const SizedBox(width: 10),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          height: 40,
          decoration: BoxDecoration(
            color:isDarkMode ? Colors.grey[900] : AppColor.background2,
            borderRadius: BorderRadius.circular(10),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: valueSortByDropdownButton,
              icon: const Icon(Icons.sort_rounded, size: 18),
              style: TextStyle(
                fontSize: 13,
                color: isDarkMode ? Colors.white : AppColor.black,
              ),
              dropdownColor: isDarkMode
                  ? const Color(0xFF2A2A2A)
                  : Colors.white,
              items: const [
                DropdownMenuItem(value: 'expiry', child: Text('تاريخ')),
                DropdownMenuItem(value: 'usage', child: Text('استخدام')),
                DropdownMenuItem(value: 'discount', child: Text('خصم')),
                DropdownMenuItem(value: 'name', child: Text('اسم')),
              ],
              onChanged: onChangedValueSortBy,
            ),
          ),
        ),
      ],
    );
  }
}
