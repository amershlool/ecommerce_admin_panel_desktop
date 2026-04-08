import 'package:flutter/material.dart';

class BuildColorChipProductDetails extends StatelessWidget {
  final Color? parseColor;

  final bool isDarkMode;

  final bool isEditing;

  final void Function()? onDeletedColor;

  final String colorName;

  const BuildColorChipProductDetails({
    super.key,
    required this.parseColor,
    required this.isDarkMode,
    required this.isEditing,
    required this.onDeletedColor,
    required this.colorName,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: parseColor,
              shape: BoxShape.circle,
              border: Border.all(
                color: isDarkMode ? Colors.white30 : Colors.grey[400]!,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            colorName,
            style: TextStyle(
              fontSize: 12,
              color: isDarkMode ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
      backgroundColor: isDarkMode ? Colors.grey[800] : Colors.white,
      deleteIcon: isEditing ? const Icon(Icons.close, size: 16) : null,
      onDeleted: isEditing ?  onDeletedColor : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isDarkMode ? Colors.white24 : Colors.grey[300]!,
        ),
      ),
    );
  }
}
