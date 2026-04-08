import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/addCategoryDialog/build_description_field.dart';
import 'package:flutter/material.dart';

class BuildCardCategoryDescriptions extends StatelessWidget {
  final bool isDarkMode;

  final TextEditingController descriptionArController;

  final TextEditingController descriptionEnController;

  const BuildCardCategoryDescriptions({
    super.key,
    required this.isDarkMode,
    required this.descriptionArController,
    required this.descriptionEnController,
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
              'وصف القسم',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: isDarkMode ? Colors.white : AppColor.black,
                letterSpacing: -0.5,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'أضف وصفاً مفصلاً للقسم',
              style: TextStyle(
                fontSize: 13,
                color: isDarkMode
                    ? AppColor.grey.withValues(alpha: 0.8)
                    : AppColor.darkGray,
              ),
            ),
            SizedBox(height: 40),
            Row(
              children: [
                Expanded(
                  child: BuildDescriptionField(
                    controller: descriptionArController,
                    label: 'الوصف بالعربية',
                    hint: 'أدخل وصفاً مفصلاً للقسم باللغة العربية',
                    maxLines: 4,
                    isDarkMode: isDarkMode,
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: BuildDescriptionField(
                    controller: descriptionEnController,
                    label: 'Description in English',
                    hint: 'Enter detailed description in English',
                    maxLines: 4,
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
