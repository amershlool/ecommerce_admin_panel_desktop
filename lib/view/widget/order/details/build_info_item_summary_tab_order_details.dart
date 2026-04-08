import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildInfoItemSummaryTabOrderDetails extends StatelessWidget {
 final String label;
 final String value;
 final bool isDarkMode ;
  const BuildInfoItemSummaryTabOrderDetails({super.key, required this.label, required this.value, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: isDarkMode ? Colors.grey[400] : AppColor.grey,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDarkMode ? Colors.white : AppColor.black,
            ),
          ),
        ],
      ),
    );
  }
}
