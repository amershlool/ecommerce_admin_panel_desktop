import 'package:adminluxeaura/controller/item_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/item_model.dart';
import 'package:adminluxeaura/view/widget/itemsCard/build_action_button_card_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildActionsBarCardItem extends StatelessWidget {
  final bool isDarkMode ;
  final ProductModel product ;
  final void Function()? onEdit ;
  final void Function()? onViewDetails ;
  const BuildActionsBarCardItem({super.key, required this.isDarkMode, required this.product,required this.onEdit,required this.onViewDetails});

  @override
  Widget build(BuildContext context) {
    ItemControllerImp itemControllerImp = Get.find();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.black26 : Colors.grey[50],
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
        border: Border(
          top: BorderSide(
            color: isDarkMode ? Colors.white12 : Colors.grey[200]!,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Quick Actions Menu
          PopupMenuButton<String>(
            padding: EdgeInsets.zero,
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.white10 : Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isDarkMode ? Colors.white24 : Colors.grey[300]!,
                ),
              ),
              child: Icon(
                Icons.more_vert,
                size: 18,
                color: isDarkMode ? Colors.white70 : AppColor.grey,
              ),
            ),
            onSelected: (value) {
              itemControllerImp.handleMenuAction(value,product.itemsId.toString());
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'view',
                child: Row(
                  children: [
                    Icon(Icons.visibility, size: 18, color: AppColor.primaryColor),
                    const SizedBox(width: 8),
                    Text('عرض التفاصيل'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'duplicate',
                child: Row(
                  children: [
                    Icon(Icons.copy, size: 18, color: AppColor.secondaryColor),
                    const SizedBox(width: 8),
                    Text('نسخ المنتج'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'status',
                child: Row(
                  children: [
                    Icon(
                     product.isActive ? Icons.block : Icons.check_circle,
                      size: 18,
                      color: product.isActive ? AppColor.dangerColor : AppColor.secondaryColor,
                    ),
                    const SizedBox(width: 8),
                    Text(product.isActive ? 'إيقاف المنتج' : 'تفعيل المنتج'),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(Icons.delete, size: 18, color: AppColor.dangerColor),
                    const SizedBox(width: 8),
                    Text('حذف المنتج'),
                  ],
                ),
              ),
            ],
          ),

          // Main Actions Buttons
          Flexible(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Edit Button
                BuildActionButtonCardItem(
                  icon: Icons.edit,
                  color: AppColor.primaryColor,
                  label: 'تعديل',
                  onPressed: onEdit,
                ),

                const SizedBox(width: 5),

                // View Button
                BuildActionButtonCardItem(
                  icon: Icons.visibility,
                  color: AppColor.secondaryColor,
                  label: 'عرض',
                  onPressed: onViewDetails,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
