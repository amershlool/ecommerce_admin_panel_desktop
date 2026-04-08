import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildToggleFieldProductDetails extends StatelessWidget {
  final String label;
  final bool value;
  final IconData icon;
  final Function(bool) onChanged;
  final bool isDarkMode ;
  final bool isEditing ;

  const BuildToggleFieldProductDetails({super.key, required this.label, required this.value, required this.icon, required this.onChanged, required this.isDarkMode, required this.isEditing});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(
          color: isDarkMode ? Colors.white24 : Colors.grey[300]!,
        ),
        borderRadius: BorderRadius.circular(10),
        color: isDarkMode ? Colors.grey[900] : Colors.grey[50],
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: value
                ? AppColor.primaryColor
                : (isDarkMode ? Colors.white60 : Colors.grey[500]),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: isEditing ? onChanged : null,
            activeColor: AppColor.primaryColor,
            activeTrackColor: AppColor.primaryColor.withValues(alpha: 0.3),
          ),
        ],
      ),
    );
  }
}
