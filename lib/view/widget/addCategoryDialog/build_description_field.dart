import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildDescriptionField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final int maxLines;
  final bool isDarkMode;

  const BuildDescriptionField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.maxLines,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: isDarkMode ? Colors.white : AppColor.black,
          ),
        ),
        SizedBox(height: 10),
        TextFormField(
          controller: controller,
          style: TextStyle(
            fontSize: 15,
            color: isDarkMode ? Colors.white : AppColor.black,
            letterSpacing: 0.2,
            fontWeight: FontWeight.w500,
          ),
          maxLines: maxLines,
          minLines: 3,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: isDarkMode ? AppColor.grey.withValues(alpha: 0.8) : AppColor.darkGray,
              fontWeight: FontWeight.w400,
            ),
            filled: true,
            fillColor: isDarkMode
                ? Colors.white.withValues(alpha: 0.05)
                : Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: AppColor.grey.withValues(alpha: 0.2),
                width: 1.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColor.primaryColor, width: 2),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            alignLabelWithHint: true,
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'هذا الحقل مطلوب';
            }

            if (value.length > 10000) {
              return 'الوصف طويل جداً';
            }

            return null;
          },
        ),
      ],
    );
  }
}
