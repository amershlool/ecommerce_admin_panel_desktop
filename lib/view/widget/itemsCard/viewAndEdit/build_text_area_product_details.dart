import 'package:flutter/material.dart';

class BuildTextAreaProductDetails extends StatelessWidget {
  final TextEditingController textEditingController;
  final String label;
  final String hint;
  final double height;
  final bool isDarkMode ;
  final bool isEditing ;

  const BuildTextAreaProductDetails({super.key, required this.textEditingController, required this.label, required this.hint, required this.height, required this.isDarkMode, required this.isEditing});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color:isDarkMode ? Colors.white70 : Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: height,
          decoration: BoxDecoration(
            border: Border.all(
              color:isDarkMode ? Colors.white24 : Colors.grey[300]!,
            ),
            borderRadius: BorderRadius.circular(10),
            color: isDarkMode ? Colors.grey[900] : Colors.grey[50],
          ),
          child: TextField(
            controller: textEditingController,
            enabled: isEditing,
            maxLines: null,
            style: TextStyle(
              color: isDarkMode ? Colors.white : Colors.black,
              fontSize: 14,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                color: isDarkMode ? Colors.white38 : Colors.grey[500],
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
            ),
          ),
        ),
      ],
    );
  }
}
