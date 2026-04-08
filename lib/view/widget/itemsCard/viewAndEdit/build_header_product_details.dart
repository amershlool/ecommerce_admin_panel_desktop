import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_header_button_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_status_chip_product_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildHeaderProductDetails extends StatelessWidget {
  final bool isDarkMode ;
  final bool isEditing ;
  final  String itemId ;
  final bool isActive ;
  final bool isNewProduct ;
  final void Function()? toggleEditMode;
  const BuildHeaderProductDetails({super.key, required this.isDarkMode, required this.isEditing, required this.itemId, required this.isActive, required this.isNewProduct,required this.toggleEditMode});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 32),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF16161D) : AppColor.primaryColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left side
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.shopping_bag_outlined, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    isEditing ? 'تعديل المنتج' : 'تفاصيل المنتج',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.5,
                    ),
                  ),
                  Text(
                    'رقم المنتج: $itemId',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Center - Status
          Row(
            children: [
              BuildStatusChipProductDetails(
                label: isActive ? 'نشط' : 'متوقف',
                color: isActive ? AppColor.secondaryColor : AppColor.dangerColor,
                icon: isActive ? Icons.check_circle : Icons.block,
              ),
              const SizedBox(width: 12),
              BuildStatusChipProductDetails(
                label: isNewProduct ? 'جديد' : 'قديم',
                color: AppColor.accentColor,
                icon: Icons.new_releases,
              ),
            ],
          ),

          // Right side - Actions
          Row(
            children: [
              BuildHeaderButtonProductDetails(
                icon: isEditing ? Icons.visibility_outlined : Icons.edit_outlined,
                label: isEditing ? 'معاينة' : 'تعديل',
                color: isEditing ? AppColor.accentColor : Colors.white,
                onTap: toggleEditMode,
              ),
              const SizedBox(width: 12),
              IconButton(
                onPressed: () => Get.back(),
                icon: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.close, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
