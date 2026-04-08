import 'package:flutter/material.dart';

class BuildSizeChipProductDetails extends StatelessWidget {
  final String sizeName ;
  final bool isDarkMode ;
  final bool isEditing ;
  final void Function()? onDeletedSize ;
  const BuildSizeChipProductDetails({super.key, required this.sizeName, required this.isDarkMode, required this.isEditing,required this.onDeletedSize});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        sizeName,
        style: TextStyle(
          fontSize: 12,
          color: isDarkMode ? Colors.white : Colors.black,
        ),
      ),
      backgroundColor: isDarkMode ? Colors.grey[800] : Colors.white,
      deleteIcon: isEditing ? const Icon(Icons.close, size: 16) : null,
      onDeleted: isEditing ?  onDeletedSize : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isDarkMode ? Colors.white24 : Colors.grey[300]!,
        ),
      ),
    );
  }
}
