import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildFooterProductDetails extends StatelessWidget {
  final bool isDarkMode ;
  final void Function()? onPressedDeleteProduct ;
  final void Function()? onPressedSaveProduct ;
  const BuildFooterProductDetails({super.key, required this.isDarkMode,required this.onPressedDeleteProduct,required this.onPressedSaveProduct});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF16161D) : Colors.grey[50],
        border: Border(
          top: BorderSide(
            color: isDarkMode ? Colors.white12 : Colors.grey[400]!,
          ),
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left side - Delete button
          ElevatedButton.icon(
            onPressed: onPressedDeleteProduct,
            icon: const Icon(Icons.delete_outline, size: 18),
            label: const Text('حذف المنتج'),
            style: ElevatedButton.styleFrom(
              // backgroundColor: AppColor.dangerColor.withValues(alpha: 0.1),
              foregroundColor: AppColor.dangerColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(color: AppColor.dangerColor),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),

          // Right side - Save/Cancel
          Row(
            children: [
              OutlinedButton(
                onPressed: () => Get.back(),
                style: OutlinedButton.styleFrom(
                  foregroundColor: isDarkMode
                      ? Colors.white70
                      : AppColor.grey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  side: BorderSide(
                    color: isDarkMode
                        ? Colors.white24
                        : Colors.grey[300]!,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                ),
                child: const Text('إلغاء'),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: onPressedSaveProduct,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                  shadowColor: AppColor.primaryColor.withValues(alpha: 0.3),
                  elevation: 5,
                ),
                child: const Row(
                  children: [
                    Icon(Icons.save_outlined, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'حفظ التغييرات',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
