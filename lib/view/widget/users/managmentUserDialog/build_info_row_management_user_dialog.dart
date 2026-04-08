import 'package:flutter/material.dart';

class BuildInfoRowManagementUserDialog extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isDarkMode ;

  const BuildInfoRowManagementUserDialog({super.key, required this.icon, required this.label, required this.value, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 14,
          color: isDarkMode ? Colors.white60 : Colors.grey[500],
        ),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: TextStyle(
            fontSize: 12,
            color: isDarkMode ? Colors.white60 : Colors.grey[600],
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 12,
            color: isDarkMode ? Colors.white : Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
