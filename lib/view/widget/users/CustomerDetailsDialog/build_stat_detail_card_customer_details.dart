import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildStatDetailCardCustomerDetails extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final bool isDarkMode ;

  const BuildStatDetailCardCustomerDetails({super.key, required this.title, required this.value, required this.icon, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDarkMode ? Colors.white10 : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDarkMode ? Colors.white24 : Colors.grey[200]!,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColor.primaryColor),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
            ),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: isDarkMode ? Colors.white70 : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
