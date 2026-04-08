import 'package:adminluxeaura/view/widget/addProductDialog/build_add_color_form.dart';
import 'package:flutter/material.dart';

class BuildColorChip extends StatelessWidget {
  final bool isDarkMode;

  final String nameColor;

  final String hexColor;

  final List<Map<String, dynamic>> selectedColors;

  const BuildColorChip({
    super.key,
    required this.isDarkMode,
    required this.nameColor,
    required this.selectedColors,
    required this.hexColor,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: isDarkMode ? Colors.grey[800] : Colors.grey[100],
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: getColorFromHex(hexColor),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: Colors.grey),
            ),
          ),
          const SizedBox(width: 8),
          Text(nameColor),
        ],
      ),
      deleteIcon: const Icon(Icons.close, size: 16),
      onDeleted: () {
        selectedColors.remove(hexColor);
      },
    );
  }
}
