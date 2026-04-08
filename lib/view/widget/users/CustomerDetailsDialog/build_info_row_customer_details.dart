import 'package:flutter/material.dart';

class BuildInfoRowCustomerDetails extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool isDarkMode ;

  const BuildInfoRowCustomerDetails({super.key, required this.label, required this.value, this.valueColor, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: isDarkMode ? Colors.white70 : Colors.grey[600],
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            color: valueColor ?? (isDarkMode ? Colors.white : Colors.black),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
