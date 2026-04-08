import 'package:flutter/material.dart';

class BuildFormFieldManagementUserDialog extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData icon;
  TextInputType? keyboardType;
  bool obscureText ;
  String? hintText;
  final bool isDarkMode ;

   BuildFormFieldManagementUserDialog({super.key, required this.label, required this.controller, required this.icon,this.keyboardType,this.hintText,this.obscureText= false, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: isDarkMode ? Colors.white70 : Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: isDarkMode ? Colors.white10 : Colors.grey[50],
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isDarkMode ? Colors.white24 : Colors.grey[200]!,
            ),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            obscureText: obscureText,
            style: TextStyle(
              color: isDarkMode ? Colors.white : Colors.black,
              fontSize: 14,
            ),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(
                color: isDarkMode ? Colors.white60 : Colors.grey[500],
              ),
              prefixIcon: Icon(
                icon,
                color: isDarkMode ? Colors.white60 : Colors.grey[500],
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 14),
            ),
          ),
        ),
      ],
    );
  }
}
