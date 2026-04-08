import 'package:adminluxeaura/view/widget/addProductDialog/addDetailsSupItem/build_basic_info_tab_sup_Item_dialog.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/addDetailsSupItem/build_description_tab_sup_Item_dialog.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/addDetailsSupItem/build_price_stock_tab_sup_Item_dialog.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/addDetailsSupItem/build_tab_button_sup_Item_dialog.dart';
import 'package:flutter/material.dart';

class BuildRightSideSupItemDialog extends StatelessWidget {
  final int currentTab;
  final void Function()? onTap1;
  final void Function()? onTap2;
  final void Function()? onTap3;

  final TextEditingController supItemNameArController;
  final TextEditingController supItemNameEnController;
  final TextEditingController supItemCountController;
  final TextEditingController supItemPriceController;
  final TextEditingController supItemDiscountController;
  final TextEditingController supItemCountSuperPriceController;
  final TextEditingController supItemSuperPriceController;
  final TextEditingController supItemDescArController;
  final TextEditingController subItemDescEnController;

  // 🔴 NEW: المتغيرات الجديدة
  final String? selectedColor;
  final String? selectedSize;
  final Function(String?)? onColorChanged;
  final Function(String?)? onSizeChanged;
  final List<String> availableColors;
  final List<String> availableSizes;
  final bool isActive;
  final bool isNew;
  final Function(bool)? onActiveChanged;
  final Function(bool)? onNewChanged;

  final String calculateDiscountedPrice;
  final void Function()? onPressedSaveData;

  const BuildRightSideSupItemDialog({
    super.key,
    required this.currentTab,
    required this.onTap1,
    required this.onTap2,
    required this.onTap3,
    required this.supItemNameArController,
    required this.supItemNameEnController,
    required this.supItemCountController,
    required this.supItemPriceController,
    required this.supItemDiscountController,
    required this.supItemCountSuperPriceController,
    required this.supItemSuperPriceController,
    required this.calculateDiscountedPrice,
    required this.onPressedSaveData,
    required this.supItemDescArController,
    required this.subItemDescEnController,
    // 🔴 NEW: معاملات جديدة
    this.selectedColor,
    this.selectedSize,
    this.onColorChanged,
    this.onSizeChanged,
    this.availableColors = const [],
    this.availableSizes = const [],
    this.isActive = true,
    this.isNew = false,
    this.onActiveChanged,
    this.onNewChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tabs
          Container(
            height: 48,
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Row(
              children: [
                BuildTabButtonSupItemDialog(
                  label: 'المعلومات الأساسية',
                  tabIndex: 0,
                  currentTab: currentTab,
                  onTap: onTap1,
                ),
                BuildTabButtonSupItemDialog(
                  label: 'الأسعار والمخزون',
                  tabIndex: 1,
                  currentTab: currentTab,
                  onTap: onTap2,
                ),
                BuildTabButtonSupItemDialog(
                  label: 'الوصف التفصيلي',
                  tabIndex: 2,
                  currentTab: currentTab,
                  onTap: onTap3,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Tab Content
          Expanded(
            child: SingleChildScrollView(
              child: currentTab == 0
                  ? BuildBasicInfoTabSupItemDialog(
                supItemNameArController: supItemNameArController,
                supItemNameEnController: supItemNameEnController,
                supItemCountController: supItemCountController,
                // 🔴 NEW: تمرير المعاملات الجديدة
                selectedColor: selectedColor,
                selectedSize: selectedSize,
                onColorChanged: onColorChanged,
                onSizeChanged: onSizeChanged,
                availableColors: availableColors,
                availableSizes: availableSizes,
                isActive: isActive,
                isNew: isNew,
                onActiveChanged: onActiveChanged,
                onNewChanged: onNewChanged,
              )
                  : currentTab == 1
                  ? BuildPriceStockTabSupItemDialog(
                supItemPriceController: supItemPriceController,
                supItemDiscountController: supItemDiscountController,
                calculateDiscountedPrice: calculateDiscountedPrice,
                supItemCountSuperPriceController:
                supItemCountSuperPriceController,
                supItemSuperPriceController: supItemSuperPriceController,
              )
                  : BuildDescriptionTabSupItemDialog(
                supItemDescArController: supItemDescArController,
                subItemDescEnController: subItemDescEnController,
              ),
            ),
          ),

          // Save Button
          const SizedBox(height: 24),
          Center(
            child: ElevatedButton.icon(
              onPressed: onPressedSaveData,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 3,
                shadowColor: Colors.blueAccent.withOpacity(0.3),
              ),
              icon: const Icon(Icons.save_rounded, size: 20),
              label: const Text(
                'حفظ التفاصيل',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}