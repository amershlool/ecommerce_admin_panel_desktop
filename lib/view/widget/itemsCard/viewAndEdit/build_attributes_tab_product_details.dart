import 'package:adminluxeaura/controller/product_details_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/item_colors_model.dart';
import 'package:adminluxeaura/data/model/item_sizes_model.dart';
import 'package:adminluxeaura/data/model/product_details_model.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_color_chip_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_input_field_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_section_information_card_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_size_chip_product_details.dart';
import 'package:flutter/material.dart';

class BuildAttributesTabProductDetails extends StatelessWidget {
  final bool isDarkMode;
  final bool isEditing;
  final TextEditingController newColorController;
  final TextEditingController newColorCodeController;
  final TextEditingController newSizeController;
  final void Function()? onPressedAddNewColor;
  final void Function()? onPressedAddNewSize;
  final ProductDetailsControllerImp controller; // ✅ إضافة Controller
  final List<ItemColorsModel> availableColorsList;
  final List<ItemSizesModel> availableSizesList;

  const BuildAttributesTabProductDetails({
    super.key,
    required this.isDarkMode,
    required this.isEditing,
    required this.newColorController,
    required this.newColorCodeController,
    required this.onPressedAddNewColor,
    required this.controller, // ✅
    required this.newSizeController,
    required this.onPressedAddNewSize,
    required this.availableColorsList,
    required this.availableSizesList,
  });

  // دالة للتحقق إذا كان اللون محدداً - تعديلها لترجع للمتحكم
  bool _isColorSelected(ItemColorsModel availableColor) {
    // ✅ استخدام controller بدلاً من list محلية
    if (controller.selectedColor == null) return false;

    final selectedHex = controller.selectedColor!.colorHex ?? '';
    final availableHex = availableColor.colorHex ?? '';

    return _normalizeHex(selectedHex) == _normalizeHex(availableHex);
  }

  // دالة للتحقق إذا كان المقاس محدداً - تعديلها لترجع للمتحكم
  bool _isSizeSelected(ItemSizesModel availableSize) {
    // ✅ استخدام controller بدلاً من list محلية
    if (controller.selectedSize == null) return false;

    final selectedName = controller.selectedSize!.sizeName ?? '';
    final availableName = availableSize.sizeName ?? '';

    return selectedName.toLowerCase() == availableName.toLowerCase();
  }

  // معالجة اختيار اللون - تواصل مع Controller

  // معالجة اختيار المقاس - تواصل مع Controller
  void _handleSizeSelection(ItemSizesModel size, bool isSelected) {
    // ✅ استدعاء controller مباشرة
    if (isSelected) {
      controller.clearSelectedSize(); // إلغاء الاختيار
    } else {
      // تحويل ItemSizesModel إلى SizesModel إذا لزم الأمر
      final sizesModel = SizesModel(
        sizeName: size.sizeName,
      );
      controller.selectSize(sizesModel);
    }
  }

  String _normalizeHex(String hex) {
    if (hex.isEmpty) return '';
    hex = hex.toUpperCase().replaceAll('#', '').replaceAll('0X', '');
    if (hex.length == 6) {
      hex = 'FF$hex';
    }
    return hex;
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ألوان المنتج المضافة
            BuildSectionInformationCardProductDetails(
              title: 'ألوان المنتج المضافة',
              icon: Icons.palette,
              isDarkMode: isDarkMode,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: BuildInputFieldProductDetails(
                        textEditingController: newColorController,
                        label: 'اسم اللون',
                        hint: 'أدخل اسم اللون الجديد',
                        icon: Icons.color_lens,
                        isDarkMode: isDarkMode,
                        isEditing: isEditing,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: BuildInputFieldProductDetails(
                        textEditingController: newColorCodeController,
                        label: 'كود اللون',
                        hint: 'مثال : #FF0000',
                        icon: Icons.color_lens,
                        isDarkMode: isDarkMode,
                        isEditing: isEditing,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      children: [
                        SizedBox(height: 25),
                        ElevatedButton.icon(
                          onPressed: onPressedAddNewColor,
                          icon: const Icon(Icons.add, size: 18),
                          label: const Text('إضافة'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.primaryColor,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                // عرض ألوان المنتج الحالية إذا كانت موجودة
              ],
            ),

            // الألوان المتاحة للاختيار
            BuildSectionInformationCardProductDetails(
              title: 'الألوان المتاحة للاختيار',
              icon: Icons.color_lens_outlined,
              isDarkMode: isDarkMode,
              children: [
                if (availableColorsList.isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        'لا توجد ألوان متاحة حالياً',
                        style: TextStyle(
                          color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                        ),
                      ),
                    ),
                  )
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'اختر من الألوان المتاحة (${availableColorsList.length})',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: isDarkMode ? Colors.white : Colors.black,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: availableColorsList.map((availableColor) {
                          final isSelected = _isColorSelected(availableColor);

                          return _buildSelectableColorChip(
                            availableColor: availableColor,
                            isSelected: isSelected,
                            onTap: isEditing ? () {
                              if (isSelected) {
                                controller.clearSelectedColor();
                              } else {
                                final colorsModel = ColorsModel(
                                  colorName: availableColor.colorName,
                                  colorHex: availableColor.colorHex,
                                );
                                controller.selectColor(colorsModel);
                              }
                            } : null, // ❌ عندما يكون false، onTap = null
                          );
                        }).toList(),
                      ),
                    ],
                  ),
              ],
            ),

            const SizedBox(height: 24),

            // مقاسات المنتج المضافة
            BuildSectionInformationCardProductDetails(
              title: 'مقاسات المنتج المضافة',
              icon: Icons.straighten,
              isDarkMode: isDarkMode,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: BuildInputFieldProductDetails(
                        textEditingController: newSizeController,
                        label: 'اسم المقاس',
                        hint: 'أدخل اسم المقاس الجديد',
                        icon: Icons.aspect_ratio,
                        isDarkMode: isDarkMode,
                        isEditing: isEditing,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      children: [
                        SizedBox(height: 25),
                        ElevatedButton.icon(
                          onPressed: onPressedAddNewSize,
                          icon: const Icon(Icons.add, size: 18),
                          label: const Text('إضافة'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.primaryColor,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),

            // المقاسات المتاحة للاختيار
            BuildSectionInformationCardProductDetails(
              title: 'المقاسات المتاحة للاختيار',
              icon: Icons.format_size,
              isDarkMode: isDarkMode,
              children: [
                if (availableSizesList.isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        'لا توجد مقاسات متاحة حالياً',
                        style: TextStyle(
                          color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                        ),
                      ),
                    ),
                  )
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'اختر من المقاسات المتاحة (${availableSizesList.length})',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: isDarkMode ? Colors.white : Colors.black,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: availableSizesList.map((availableSize) {
                          final isSelected = _isSizeSelected(availableSize);

                          return _buildSelectableSizeChip(
                            availableSize: availableSize,
                            isSelected: isSelected,
                            onTap: isEditing ?() {
                              _handleSizeSelection(availableSize, isSelected);
                            }:null,
                          );
                        }).toList(),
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



  // Widget لعرض الالوان المتاحة مع علامة صح
  Widget _buildSelectableColorChip({
    required ItemColorsModel availableColor,
    required bool isSelected,
    required VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected
                ? AppColor.primaryColor
                : (isDarkMode ? Colors.white24 : Colors.grey[300]!),
            width: isSelected ? 2 : 1,
          ),
          color: isDarkMode ? Colors.grey[800] : Colors.grey[50],
          boxShadow: isSelected ? [
            BoxShadow(
              color: AppColor.primaryColor.withOpacity(0.2),
              blurRadius: 4,
              spreadRadius: 1,
            ),
          ] : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // دائرة اللون مع علامة صح
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: parseHexColor(availableColor.colorHex ?? '#CCCCCC'),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDarkMode ? Colors.white30 : Colors.grey[400]!,
                      width: 1,
                    ),
                  ),
                ),

                // علامة الصح
                if (isSelected)
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 8),
            Text(
              availableColor.colorName ?? 'Unknown',
              style: TextStyle(
                fontSize: 13,
                color: isDarkMode ? Colors.white : Colors.black,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            const SizedBox(width: 4),

            // أيقونة الإضافة/الحذف
            if (isEditing)
              Icon(
                isSelected ? Icons.remove_circle_outline : Icons.add_circle_outline,
                size: 18,
                color: isSelected ? Colors.red : AppColor.primaryColor,
              ),
          ],
        ),
      ),
    );
  }

  // Widget لعرض المقاسات المتاحة مع علامة صح
  Widget _buildSelectableSizeChip({
    required ItemSizesModel availableSize,
    required bool isSelected,
    required VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected
                ? AppColor.primaryColor
                : (isDarkMode ? Colors.white24 : Colors.grey[300]!),
            width: isSelected ? 2 : 1,
          ),
          color: isDarkMode ? Colors.grey[800] : Colors.grey[50],
          boxShadow: isSelected ? [
            BoxShadow(
              color: AppColor.primaryColor.withOpacity(0.2),
              blurRadius: 4,
              spreadRadius: 1,
            ),
          ] : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // دائرة المقاس مع علامة صح
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDarkMode ? Colors.white30 : Colors.grey[400]!,
                      width: 1,
                    ),
                    color: isSelected
                        ? AppColor.primaryColor.withOpacity(0.1)
                        : (isDarkMode ? Colors.grey[700] : Colors.white),
                  ),
                  child: Center(
                    child: Text(
                      availableSize.sizeName?[0] ?? 'S',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: isSelected
                            ? AppColor.primaryColor
                            : (isDarkMode ? Colors.white : Colors.black),
                      ),
                    ),
                  ),
                ),

                // علامة الصح
                if (isSelected)
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColor.primaryColor.withValues(alpha: 0.4),
                    ),
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 8),
            Text(
              availableSize.sizeName ?? 'Unknown',
              style: TextStyle(
                fontSize: 13,
                color: isDarkMode ? Colors.white : Colors.black,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            const SizedBox(width: 4),

            // أيقونة الإضافة/الحذف
            if (isEditing)
              Icon(
                isSelected ? Icons.remove_circle_outline : Icons.add_circle_outline,
                size: 18,
                color: isSelected ? Colors.red : AppColor.primaryColor,
              ),
          ],
        ),
      ),
    );
  }

  // دالة لتنظيف كود اللون
  String _cleanHexColor(String hex) {
    return hex
        .replaceAll('#', '')
        .replaceAll('0x', '')
        .trim()
        .toUpperCase();
  }
}

Color parseHexColor(String hex) {
  hex = hex.trim();
  if (hex.startsWith("0x")) {
    return Color(int.parse(hex));
  } else if (hex.startsWith("#")) {
    return Color(int.parse("0xFF${hex.substring(1)}"));
  } else {
    return Color(int.parse("0xFF$hex"));
  }
}