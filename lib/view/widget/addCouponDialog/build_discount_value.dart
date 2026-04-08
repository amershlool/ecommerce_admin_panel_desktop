import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildDiscountValue extends StatelessWidget {
  final TextEditingController controller;

  final String label;

  final String hint;

  final IconData prefixIcon;

  final int? maxLength;

  final String? suffixText;

  final TextInputType? keyboardType;

  final String? Function(String?)? validator;

  final bool isDarkMode;

  const BuildDiscountValue({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.prefixIcon,
    this.maxLength,
    this.keyboardType,
    this.suffixText,
    required this.validator,
    required this.isDarkMode,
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
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: isDarkMode ? Colors.white : AppColor.black,
              ),
            ),
            SizedBox(width: 4),
            Text(
              '*',
              style: TextStyle(
                color: AppColor.dangerColor,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        TextFormField(
          controller: controller,
          style: TextStyle(
            fontSize: 16,
            color: isDarkMode ? Colors.white : AppColor.black,
            letterSpacing: 0.2,
            fontWeight: FontWeight.w500,
          ),
          keyboardType: keyboardType,
          maxLength: maxLength,
          onChanged: (value) {},
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: isDarkMode
                  ? AppColor.grey.withValues(alpha: 0.8)
                  : AppColor.darkGray,
              fontWeight: FontWeight.w400,
            ),
            filled: true,
            fillColor: isDarkMode
                ? Colors.white.withOpacity(0.05)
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
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColor.dangerColor, width: 1.5),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColor.dangerColor, width: 2),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            prefixIcon: Icon(
              prefixIcon,
              color: AppColor.primaryColor.withValues(alpha: 0.7),
              size: 22,
            ),
            suffixText: suffixText,
            suffixStyle: TextStyle(
              color: AppColor.primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          validator: validator,
        ),
      ],
    );
  }
}
