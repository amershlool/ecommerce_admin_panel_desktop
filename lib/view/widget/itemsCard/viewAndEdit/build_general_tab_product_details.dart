import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_input_field_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_section_information_card_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_text_area_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_toggle_field_product_details.dart';
import 'package:flutter/material.dart';

class BuildGeneralTabProductDetails extends StatelessWidget {
  final bool isDarkMode;
  final bool isActive;
  final bool isNewProduct;
  final bool isFeatureProduct;
  final dynamic Function(bool) onChangedIsActive;
  final dynamic Function(bool) onChangedIsNewProduct;
  final dynamic Function(bool) onChangedIsisFeatured;
  final bool isEditing;
  final TextEditingController arabicNameController;
  final TextEditingController englishNameController;
  final TextEditingController brandController;
  final TextEditingController arabicDescriptionController;
  final TextEditingController englishDescriptionController;

  const BuildGeneralTabProductDetails({
    super.key,
    required this.isDarkMode,
    required this.arabicNameController,
    required this.isEditing,
    required this.englishNameController,
    required this.brandController,
    required this.arabicDescriptionController,
    required this.englishDescriptionController,
    required this.isActive,
    required this.isNewProduct,
    required this.onChangedIsActive,
    required this.onChangedIsNewProduct, required this.isFeatureProduct, required this.onChangedIsisFeatured,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Basic Information Card
            BuildSectionInformationCardProductDetails(
              title: 'معلومات المنتج',
              icon: Icons.info,
              isDarkMode: isDarkMode,
              children: [
                // اسم المنتج بالعربية
                BuildInputFieldProductDetails(
                  textEditingController: arabicNameController,
                  label: 'اسم المنتج (عربي)',
                  hint: "أدخل اسم المنتج باللغة بالعربية",
                  icon: Icons.text_fields,
                  isDarkMode: isDarkMode,
                  isEditing: isEditing,
                ),
                const SizedBox(height: 16),
                // اسم المنتج بالإنجليزية
                BuildInputFieldProductDetails(
                  textEditingController: englishNameController,
                  label: 'اسم المنتج (إنجليزي)',
                  hint: "Enter product name in English",
                  icon: Icons.text_fields,
                  isDarkMode: isDarkMode,
                  isEditing: isEditing,
                ),
                const SizedBox(height: 16),
                // الماركة
                BuildInputFieldProductDetails(
                  textEditingController: brandController,
                  label: 'الماركة',
                  hint: "أدخل اسم الماركة",
                  icon: Icons.branding_watermark,
                  isDarkMode: isDarkMode,
                  isEditing: isEditing,
                ),
                const SizedBox(height: 16),
              ],
            ),

            const SizedBox(height: 24),

            // Description Card
            BuildSectionInformationCardProductDetails(
              title: 'وصف المنتج',
              icon: Icons.description,
              isDarkMode: isDarkMode,
              children: [
                // الوصف العربي
                BuildTextAreaProductDetails(
                  textEditingController: arabicDescriptionController,
                  label: 'الوصف (عربي)',
                  hint: 'أدخل وصف المنتج باللغة العربية...',
                  height: 120,
                  isDarkMode: isDarkMode,
                  isEditing: isEditing,
                ),
                const SizedBox(height: 16),

                // الوصف الإنجليزي
                BuildTextAreaProductDetails(
                  textEditingController: englishDescriptionController,
                  label: 'الوصف (إنجليزي)',
                  hint: 'Enter product description in English...',
                  height: 120,
                  isDarkMode: isDarkMode,
                  isEditing: isEditing,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Status Card
            BuildSectionInformationCardProductDetails(
              title: 'حالة المنتج',
              icon: Icons.settings,
              isDarkMode: isDarkMode,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: BuildToggleFieldProductDetails(
                        label: 'المنتج نشط',
                        value: isActive,
                        icon: Icons.check_circle,
                        onChanged: onChangedIsActive,
                        isDarkMode: isDarkMode,
                        isEditing: isEditing,
                      ),
                    ),

                    const SizedBox(width: 16),
                    Expanded(
                      child: BuildToggleFieldProductDetails(
                        label: 'منتج جديد',
                        value: isNewProduct,
                        icon: Icons.new_releases,
                        onChanged: onChangedIsNewProduct,
                        isDarkMode: isDarkMode,
                        isEditing: isEditing,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: BuildToggleFieldProductDetails(
                        label: 'منتج مميز',
                        value: isFeatureProduct,
                        icon: Icons.new_releases,
                        onChanged: onChangedIsisFeatured,
                        isDarkMode: isDarkMode,
                        isEditing: isEditing,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
