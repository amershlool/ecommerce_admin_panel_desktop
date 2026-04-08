import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildToggleSwitch extends StatelessWidget {
  final bool value;
  final String label;
  final Function(bool) onChanged;
  final bool isDarkMode;
  const BuildToggleSwitch({
    super.key,
    required this.value,
    required this.label,
    required this.onChanged,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: AppColor.primaryColor,
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
          ),
        ),
      ],
    );
  }
}
