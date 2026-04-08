import 'package:adminluxeaura/data/model/categories_model.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/build_category_dropdown.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/build_text_field.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/build_toggle_switch.dart';
import 'package:flutter/material.dart';

class BuildBasicInfoTab extends StatelessWidget {
  final Key? keyForm;
  final bool isDarkMode;

  final int? selectedCategoryId;
  final TextEditingController? newCategoryController;
  final List<CategoriesModel> existingCategories;
  final void Function(int?) onCategoryChanged;

  final TextEditingController nameArController;
  final TextEditingController nameEnController;
  final TextEditingController brandController;
  final TextEditingController descriptionArController;
  final TextEditingController descriptionErController;
  final TextEditingController priceController;
  final TextEditingController superPriceController;
  final TextEditingController countSuperPriceController;
  final TextEditingController discountController;
  final TextEditingController stockController;

  final bool isActive;
  final bool isNewProduct;
  final bool isFeatured;

  final ValueChanged<bool> onActiveChanged;
  final ValueChanged<bool> onNewProductChanged;
  final ValueChanged<bool> onFeaturedChanged;

  const BuildBasicInfoTab({
    super.key,
    required this.keyForm,
    required this.isDarkMode,
    required this.selectedCategoryId,
    required this.newCategoryController,
    required this.existingCategories,
    required this.onCategoryChanged,
    required this.nameArController,
    required this.nameEnController,
    required this.brandController,
    required this.descriptionArController,
    required this.descriptionErController,
    required this.priceController,
    required this.discountController,
    required this.stockController,
    required this.isActive,
    required this.isNewProduct,
    required this.isFeatured,
    required this.onActiveChanged,
    required this.onNewProductChanged,
    required this.onFeaturedChanged, required this.superPriceController, required this.countSuperPriceController,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: keyForm,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BuildCategoryDropdown(
              isDarkMode: isDarkMode,
              selectedCategoryId: selectedCategoryId,
              newCategoryController: newCategoryController,
              existingCategories: existingCategories,
              onCategoryChanged: onCategoryChanged,
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: BuildTextField(
                    controller: nameArController,
                    label: 'اسم المنتج (عربي)',
                    required: true,
                    isDarkMode: isDarkMode,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: BuildTextField(
                    controller: nameEnController,
                    label: 'اسم المنتج (إنجليزي)',
                    required: true,
                    isDarkMode: isDarkMode,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            //الماركه
            BuildTextField(
              controller: brandController,
              label: 'الماركة',
              required: false,
              isDarkMode: isDarkMode,
            ),
            const SizedBox(height: 16),
            //الوصف
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: BuildTextField(
                    controller: descriptionArController,
                    label: 'الوصف (عربي)',
                    required: true,
                    isDarkMode: isDarkMode,
                    maxLine: 4,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: BuildTextField(
                    controller: descriptionErController,
                    label: 'الوصف (انجليزي)',
                    required: true,
                    isDarkMode: isDarkMode,
                    maxLine: 4,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            //صف السعر والخصم والمخزون
            Row(
              children: [
                Expanded(
                  child: BuildTextField(
                    controller: priceController,
                    label: 'السعر الأساسي (دينار اردني)',
                    required: true,
                    isDarkMode: isDarkMode,
                    maxLine: 1,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: BuildTextField(
                    controller: discountController,
                    label: 'نسبة الخصم (%)',
                    required: false,
                    isDarkMode: isDarkMode,
                    maxLine: 1,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: BuildTextField(
                    controller: stockController,
                    label: 'الكمية في المخزون',
                    required: true,
                    isDarkMode: isDarkMode,
                    maxLine: 1,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(children: [
              Expanded(
                child: BuildTextField(
                  controller: superPriceController,
                  label: 'السعر لبائع جملة (دينار اردني)',
                  required: true,
                  isDarkMode: isDarkMode,
                  maxLine: 1,
                ),
              ),
              SizedBox(width: 20,),
              Expanded(
                child: BuildTextField(
                  controller: countSuperPriceController,
                  label: 'الكمية المطلوبه لبائع الجملة',
                  required: true,
                  isDarkMode: isDarkMode,
                  maxLine: 1,
                ),
              ),

            ],),
            Row(
              children: [
                BuildToggleSwitch(
                  value: isActive,
                  label: 'منتج نشط',
                  isDarkMode: isDarkMode,
                  onChanged: onActiveChanged,
                ),
                const SizedBox(width: 20),

                BuildToggleSwitch(
                  value: isNewProduct,
                  label: 'منتج جديد',
                  isDarkMode: isDarkMode,
                  onChanged: onNewProductChanged,
                ),
                const SizedBox(width: 20),

                BuildToggleSwitch(
                  value: isFeatured,
                  label: 'منتج مميز',
                  isDarkMode: isDarkMode,
                  onChanged: onFeaturedChanged,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
