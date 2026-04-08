import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildQuickStatTabProductOrderDetails extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final bool isDarkMode ;

  const BuildQuickStatTabProductOrderDetails({super.key, required this.title, required this.value, required this.icon, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColor.primaryColor, size: 20),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Colors.white : AppColor.black,
          ),
        ),
        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            color: isDarkMode ? Colors.grey[400] : AppColor.grey,
          ),
        ),
      ],
    );
  }
}
