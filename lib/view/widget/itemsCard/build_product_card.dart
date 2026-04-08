import 'package:adminluxeaura/controller/product_details_controller.dart';
import 'package:adminluxeaura/data/model/item_model.dart';
import 'package:adminluxeaura/view/widget/itemsCard/build_actions_bar_card_item.dart';
import 'package:adminluxeaura/view/widget/itemsCard/build_header_card_item.dart';
import 'package:adminluxeaura/view/widget/itemsCard/build_image_section_card_item.dart';
import 'package:adminluxeaura/view/widget/itemsCard/build_info_section_card_item.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_product_details_dialog.dart';
import 'package:flutter/material.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:get/get.dart';

class ProfessionalProductCard extends StatefulWidget {
  final ProductModel product;
  final bool isDarkMode;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onToggleStatus;
  final VoidCallback onViewDetails;
  final VoidCallback onDuplicate;
  final bool isSelected;

  const ProfessionalProductCard({
    super.key,
    required this.product,
    required this.isDarkMode,
    required this.onEdit,
    required this.onDelete,
    required this.onToggleStatus,
    required this.onViewDetails,
    required this.onDuplicate,
    this.isSelected = false,
  });

  @override
  State<ProfessionalProductCard> createState() =>
      _ProfessionalProductCardState();
}

class _ProfessionalProductCardState extends State<ProfessionalProductCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Container(
        decoration: BoxDecoration(
          color: widget.isDarkMode ? const Color(0xFF1E1E2E) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: AppColor.primaryColor.withValues(alpha: 0.2),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 5),
                  ),
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
          border: Border.all(
            color: widget.isSelected
                ? AppColor.primaryColor
                : (widget.isDarkMode ? Colors.white12 : Colors.grey[100]!),
            width: widget.isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with Selection and Status Badges
            BuildHeaderCardItem(
              product: widget.product,
              isDarkMode: widget.isDarkMode,
            ),
            // Product Image with Overlays
            BuildImageSectionCardItem(
              isDarkMode: widget.isDarkMode,
              product: widget.product,
            ),
            // Product Info
            BuildInfoSectionCardItem(
              product: widget.product,
              isDarkMode: widget.isDarkMode,
            ),
            // Actions Bar
            BuildActionsBarCardItem(
              isDarkMode: widget.isDarkMode,
              product: widget.product,
              onEdit: () async{
                Get.back();
                ProductDetailsControllerImp productDetailsControllerImp = Get.find();
                await  productDetailsControllerImp.getData(widget.product.itemsId.toString());
                productDetailsControllerImp.isEditing = true;
                Get.dialog(
                  AdvancedProductEditor(isDarkMode: widget.isDarkMode),
                );
              },
              onViewDetails: ()async {
                Get.back();
                ProductDetailsControllerImp productDetailsControllerImp = Get.find();
             await  productDetailsControllerImp.getData(widget.product.itemsId.toString());
             productDetailsControllerImp.isEditing = false;
                Get.dialog(
                  AdvancedProductEditor(isDarkMode: widget.isDarkMode),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
