import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildQuickActionsFab extends StatelessWidget {
  final bool isDarkMode;
  final void Function()? onPressed ;
  const BuildQuickActionsFab({super.key, required this.isDarkMode, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: onPressed ,
      backgroundColor: AppColor.primaryColor,
      foregroundColor: Colors.white,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      icon: const Icon(Icons.add, size: 24),
      label: const Text(
        'إضافة جديد',
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }
}
