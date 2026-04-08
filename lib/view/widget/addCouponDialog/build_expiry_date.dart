import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildExpiryDate extends StatelessWidget {
  final bool isDarkMode ;
  final void Function()? onTap ;
  final TextEditingController expiryDateController ;
  const BuildExpiryDate({super.key, required this.isDarkMode,required this.onTap, required this.expiryDateController});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'تاريخ الانتهاء',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: isDarkMode ? Colors.white : AppColor.black,
          ),
        ),
        SizedBox(height: 10),
        GestureDetector(
          onTap: onTap,
          child: AbsorbPointer(
            child: TextFormField(
              controller: expiryDateController,
              style: TextStyle(
                fontSize: 16,
                color: isDarkMode ? Colors.white : AppColor.black,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                hintText: 'اختر التاريخ والوقت',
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
                  borderSide: BorderSide(
                    color: AppColor.primaryColor,
                    width: 2,
                  ),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                prefixIcon: Icon(
                  Icons.calendar_today_rounded,
                  color: AppColor.primaryColor.withValues(alpha: 0.7),
                  size: 22,
                ),
                suffixIcon: Icon(
                  Icons.arrow_drop_down_rounded,
                  color: AppColor.grey.withValues(alpha: 0.6),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
