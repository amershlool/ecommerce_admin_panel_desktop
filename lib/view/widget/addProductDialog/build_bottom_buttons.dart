import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildBottomButtons extends StatelessWidget {
  final bool isDarkMode ;
  final void Function()? onPressedSave ;
  const BuildBottomButtons({super.key, required this.isDarkMode,required this.onPressedSave});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton.icon(
            onPressed: () => Get.back() ,
            icon: const Icon(Icons.cancel_outlined, size: 20),
            label: const Text('إلغاء'),
            style: TextButton.styleFrom(
              foregroundColor: isDarkMode
                  ? Colors.grey[400]
                  : Colors.grey[600],
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),

          Row(
            children: [
              ElevatedButton.icon(
                onPressed: onPressedSave,
                icon: const Icon(Icons.save, size: 20),
                label: const Text('حفظ ونشر المنتج'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

}
