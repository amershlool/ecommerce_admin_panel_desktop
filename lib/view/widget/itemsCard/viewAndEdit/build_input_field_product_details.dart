import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildInputFieldProductDetails extends StatelessWidget {
  final TextEditingController textEditingController;
  final String label;
  final String hint;
  final IconData icon;
  final bool isDarkMode;

  final bool isEditing;

  TextInputType keyboardType = TextInputType.text;
  String? prefix;
  String? suffix;

  BuildInputFieldProductDetails({
    super.key,
    required this.textEditingController,
    required this.label,
    required this.hint,
    required this.icon,
    required this.isDarkMode,
    required this.isEditing,
    this.prefix,
    this.suffix,

  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isDarkMode ? Colors.white70 : Colors.grey[700],
              ),
            ),
            Text(' *', style: TextStyle(color: AppColor.dangerColor)),
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: textEditingController,
          keyboardType: keyboardType,
          enabled: isEditing,
          style: TextStyle(
            color: isDarkMode ? Colors.white : Colors.black,
            fontSize: 14,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: isDarkMode ? Colors.white38 : Colors.grey[500],
            ),
            prefixIcon: Icon(
              icon,
              size: 20,
              color: isDarkMode ? Colors.white60 : Colors.grey[500],
            ),
            prefixText: prefix,
            suffixText: suffix,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: isDarkMode ? Colors.white24 : Colors.grey[300]!,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: isDarkMode ? Colors.white24 : Colors.grey[300]!,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AppColor.primaryColor, width: 2),
            ),
            filled: true,
            fillColor: isDarkMode ? Colors.grey[900] : Colors.grey[50],
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
        ),
      ],
    );
  }
}
