import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/categories_model.dart';
import 'package:adminluxeaura/linkapi.dart';
import 'package:adminluxeaura/view/widget/addCategoryDialog/show_add_category_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BuildCategoryDropdown extends StatelessWidget {
  final bool isDarkMode;
  final int? selectedCategoryId;
  final TextEditingController? newCategoryController;
  final List<CategoriesModel> existingCategories;
  final void Function(int?) onCategoryChanged;

  const BuildCategoryDropdown({
    super.key,
    required this.isDarkMode,
    required this.selectedCategoryId,
    required this.newCategoryController,
    required this.existingCategories,
    required this.onCategoryChanged,
  });

  @override
  Widget build(BuildContext context) {
    final selectedCategoryName = selectedCategoryId == null
        ? null
        : existingCategories.firstWhere(
            (cat) => cat.categoriesId== selectedCategoryId,
          ).categoriesNameAr;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'القسم *',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
              ),
            ),
            TextButton.icon(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AddCategoryDialog(
                      onSave: (onSave) {},
                      isDarkMode: isDarkMode,
                    );
                  },
                );
              },
              icon: const Icon(Icons.add, size: 18),
              label: const Text('إضافة قسم جديد'),
              style: TextButton.styleFrom(
                foregroundColor: AppColor.primaryColor,
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        Container(
          width: 400,
          decoration: BoxDecoration(
            border: Border.all(
              color: isDarkMode ? Colors.grey[700]! : Colors.grey[300]!,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<int>(
              value: selectedCategoryId,
              isExpanded: true,
              items: [
                const DropdownMenuItem<int>(
                  value: null,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text('اختر القسم'),
                  ),
                ),
                ...existingCategories.map((category) {
                  return DropdownMenuItem<int>(
                    value: category.categoriesId,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        children: [
                          SvgPicture.network(
                            "${AppLink.imageCategories}/${category.categoriesImageURL}",
                            width: 18,   // حجم الصورة مثل الـ Icon
                            height: 18,
                            placeholderBuilder: (context) => CircularProgressIndicator(strokeWidth: 1.5),
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(width: 40),
                          Text(category.categoriesNameAr!),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ],
              onChanged: onCategoryChanged,
            ),
          ),
        ),

        if (selectedCategoryName != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              children: [
                const Icon(Icons.check_circle, size: 16, color: Colors.green),
                const SizedBox(width: 8),
                Text(
                  'القسم المحدد: $selectedCategoryName',
                  style: TextStyle(
                    fontSize: 12,
                    color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
