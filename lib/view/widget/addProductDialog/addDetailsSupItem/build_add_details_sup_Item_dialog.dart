import 'dart:io';

import 'package:adminluxeaura/view/widget/addProductDialog/addDetailsSupItem/build_header_sup_item.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/addDetailsSupItem/build_left_side_sup_Item_dialog.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/addDetailsSupItem/build_right_side_sup_Item_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildAddDetailsSupItemDialog extends StatefulWidget {
  final File image;
  final Map<String, dynamic>? initialData;
  final List<String> availableColors;
  final List<String> availableSizes;
  final Function(Map<String, dynamic>) onSave;

  const BuildAddDetailsSupItemDialog({
    super.key,
    required this.image,
    this.initialData,
    required this.onSave,
    this.availableColors = const [], // 🔴 NEW
    this.availableSizes = const [],  // 🔴 NEW
  });

  @override
  State<BuildAddDetailsSupItemDialog> createState() =>
      _BuildAddDetailsSupItemDialogState();
}

class _BuildAddDetailsSupItemDialogState
    extends State<BuildAddDetailsSupItemDialog> {
  // Controllers for all fields
  final TextEditingController supItemNameArController = TextEditingController();
  final TextEditingController supItemNameEnController = TextEditingController();
  final TextEditingController supItemDescArController = TextEditingController();
  final TextEditingController supItemDescEnController = TextEditingController();
  final TextEditingController supItemPriceController = TextEditingController();
  final TextEditingController supItemSuperPriceController = TextEditingController();
  final TextEditingController supItemCountSuperPriceController = TextEditingController();
  final TextEditingController supItemDiscountController = TextEditingController();
  final TextEditingController supItemCountController = TextEditingController();

  // Selected values
  String? _selectedColor;
  String? _selectedSize;

  // Toggle values
  bool _isActive = true;
  bool _isNew = false;

  // Current tab
  int _currentTab = 0;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  void _loadInitialData() {
    if (widget.initialData != null) {
      supItemNameArController.text =
          widget.initialData!['image_name_ar']?.toString() ?? '';  // 🔴 تعديل
      supItemNameEnController.text =
          widget.initialData!['image_name_en']?.toString() ?? '';
      supItemDescArController.text =
          widget.initialData!['image_description_ar']?.toString() ?? '';
      supItemDescEnController.text =
          widget.initialData!['image_description_en']?.toString() ?? '';
      supItemPriceController.text =
          (widget.initialData!['image_price'] ?? 0.0).toString();
      supItemSuperPriceController.text =
          (widget.initialData!['super_price'] ?? 0.0).toString();
      supItemCountSuperPriceController.text =
          (widget.initialData!['count_super_price'] ?? 0).toString();
      supItemDiscountController.text =
          (widget.initialData!['image_discount'] ?? 0).toString();
      supItemCountController.text =
          (widget.initialData!['image_count'] ?? 1).toString();
      _selectedColor = widget.initialData!['image_color']?.toString();
      _selectedSize = widget.initialData!['image_size']?.toString();
      _isActive = widget.initialData!['items_active'] == 1;
      _isNew = widget.initialData!['isNew'] == 1;
    }
  }
  void _saveData() {
    final data = {
      'image_name_ar': supItemNameArController.text,
      'image_name_en': supItemNameEnController.text,
      'image_description_ar': supItemDescArController.text,
      'image_description_en': supItemDescEnController.text,
      'image_price': double.tryParse(supItemPriceController.text) ?? 0.0,
      'super_price': double.tryParse(supItemSuperPriceController.text) ?? 0.0,
      'count_super_price': int.tryParse(supItemCountSuperPriceController.text) ?? 0,
      'image_discount': int.tryParse(supItemDiscountController.text) ?? 0,
      'image_count': int.tryParse(supItemCountController.text) ?? 1,
      'image_color': _selectedColor ?? '',
      'image_size': _selectedSize ?? '',
      'items_active': _isActive ? 1 : 0,
      'isNew': _isNew ? 1 : 0,
    };

    widget.onSave(data);

    Get.snackbar(
      'نجاح',
      'تم حفظ تفاصيل المنتج بنجاح',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
    Get.back();

  }

  // 🔴 NEW: دالة لتحديث اللون المحدد
  void _updateSelectedColor(String? color) {
    setState(() {
      _selectedColor = color;
    });
  }

  // 🔴 NEW: دالة لتحديث المقاس المحدد
  void _updateSelectedSize(String? size) {
    setState(() {
      _selectedSize = size;
    });
  }

  // 🔴 NEW: دالة لحساب السعر بعد الخصم
  String _calculateDiscountedPrice() {
    try {
      final price = double.tryParse(supItemPriceController.text) ?? 0.0;
      final discount = int.tryParse(supItemDiscountController.text) ?? 0;

      if (price > 0 && discount > 0) {
        final discountedPrice = price - (price * discount / 100);
        return discountedPrice.toStringAsFixed(2);
      }
      return price.toStringAsFixed(2);
    } catch (e) {
      return "0.00";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        height: MediaQuery.of(context).size.height * 0.85,
        constraints: const BoxConstraints(
          maxWidth: 900,
          maxHeight: 700,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 40,
              spreadRadius: 0,
              offset: const Offset(0, 20),
            ),
          ],
        ),
        child: Column(
          children: [
            // Header
            BuildHeaderSupItem(),

            // Main Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left Side
                    BuildLeftSideSupItemDialog(image: widget.image),

                    const SizedBox(width: 24),

                    // Right Side - Form
                    BuildRightSideSupItemDialog(
                      currentTab: _currentTab,
                      onTap1: () {
                        setState(() {
                          _currentTab = 0;
                        });
                      },
                      onTap2: () {
                        setState(() {
                          _currentTab = 1;
                        });
                      },
                      onTap3: () {
                        setState(() {
                          _currentTab = 2;
                        });
                      },
                      supItemNameArController: supItemNameArController,
                      supItemNameEnController: supItemNameEnController,
                      supItemCountController: supItemCountController,
                      supItemPriceController: supItemPriceController,
                      supItemDiscountController: supItemDiscountController,
                      supItemCountSuperPriceController: supItemCountSuperPriceController,
                      supItemSuperPriceController: supItemSuperPriceController,
                      calculateDiscountedPrice: _calculateDiscountedPrice(),
                      onPressedSaveData: _saveData,
                      supItemDescArController: supItemDescArController,
                      subItemDescEnController: supItemDescEnController,
                      // 🔴 NEW: تمرير الدوال والمتغيرات الجديدة
                      selectedColor: _selectedColor,
                      selectedSize: _selectedSize,
                      onColorChanged: _updateSelectedColor,
                      onSizeChanged: _updateSelectedSize,
                      availableColors: widget.availableColors,
                      availableSizes: widget.availableSizes,
                      isActive: _isActive,
                      isNew: _isNew,
                      onActiveChanged: (value) {
                        setState(() {
                          _isActive = value;
                        });
                      },
                      onNewChanged: (value) {
                        setState(() {
                          _isNew = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}