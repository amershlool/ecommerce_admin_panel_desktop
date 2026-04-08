import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/addCategoryDialog/build_name_field.dart';
import 'package:flutter/material.dart';

class BuildCardCategoryNames extends StatelessWidget {
  final bool isDarkMode;
  final TextEditingController nameArController;
  final TextEditingController nameEnController;

  const BuildCardCategoryNames({
    super.key,
    required this.isDarkMode,
    required this.nameArController,
    required this.nameEnController,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: isDarkMode ? Color(0xFF2D2D44) : AppColor.background2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isDarkMode ? Colors.grey[700]! : Colors.grey[200]!,
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'معلومات القسم',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: isDarkMode ? Colors.white : AppColor.black,
                letterSpacing: -0.5,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'أدخل اسم القسم باللغتين العربية والإنجليزية',
              style: TextStyle(
                fontSize: 13,
                color: isDarkMode
                    ? AppColor.grey.withOpacity(0.8)
                    : AppColor.darkGray,
              ),
            ),
            SizedBox(height: 40),
            Row(
              children: [
                Expanded(
                  child: BuildNameField(
                    controller: nameArController,
                    label: 'اسم القسم بالعربية',
                    hint: 'مثال: الماسكارا',
                    isRequired: true,
                    isDarkMode: isDarkMode,
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: BuildNameField(
                    controller: nameEnController,
                    label: 'Category Name in English',
                    hint: 'Example: Mascara',
                    isRequired: true,
                    isDarkMode: isDarkMode,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
