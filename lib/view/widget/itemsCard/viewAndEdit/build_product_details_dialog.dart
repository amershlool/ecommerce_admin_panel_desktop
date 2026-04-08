import 'package:adminluxeaura/controller/add_item_controller.dart';
import 'package:adminluxeaura/controller/product_details_controller.dart';
import 'package:adminluxeaura/data/model/item_colors_model.dart';
import 'package:adminluxeaura/data/model/item_sizes_model.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_attributes_tab_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_footer_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_general_tab_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_header_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_media_tab_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_pricing_tab_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_tabs_product_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdvancedProductEditor extends StatefulWidget {
  final bool isDarkMode;

  const AdvancedProductEditor({super.key, required this.isDarkMode});

  @override
  State<AdvancedProductEditor> createState() => _AdvancedProductEditorState();
}

class _AdvancedProductEditorState extends State<AdvancedProductEditor>
    with SingleTickerProviderStateMixin {
  late TabController tabControllerProductDetails;

  @override
  void initState() {
    super.initState();
    tabControllerProductDetails = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    tabControllerProductDetails.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: Container(
        width: 1200,
        height: 800,
        decoration: BoxDecoration(
          color: widget.isDarkMode ? const Color(0xFF0F0F14) : Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.4),
              blurRadius: 40,
              spreadRadius: 0,
              offset: const Offset(0, 20),
            ),
          ],
        ),
        child: GetBuilder<ProductDetailsControllerImp>(
          builder: (controller) {
            if (controller.productDetails == null) {
              return const Center(child: CircularProgressIndicator());
            }

            return Column(
              children: [
                // Header
                BuildHeaderProductDetails(
                  isDarkMode: widget.isDarkMode,
                  isEditing: controller.isEditing,
                  itemId: controller.productDetails!.product!.itemsId
                      .toString(),
                  isActive: controller.isActive,
                  isNewProduct: controller.isNewProduct,
                  toggleEditMode: () {
                    controller.toggleEditMode();
                  },
                ),
                // Tabs
                BuildTabsProductDetails(
                  isDarkMode: widget.isDarkMode,
                  tabControllerProductDetails: tabControllerProductDetails,
                ),
                // Content
                Expanded(
                  child: TabBarView(
                    controller: tabControllerProductDetails,
                    children: [
                      BuildGeneralTabProductDetails(
                        isDarkMode: widget.isDarkMode,
                        arabicNameController: controller.arabicNameController,
                        isEditing: controller.isEditing,
                        englishNameController: controller.englishNameController,
                        brandController: controller.brandController,
                        arabicDescriptionController:
                            controller.arabicDescriptionController,
                        englishDescriptionController:
                            controller.englishDescriptionController,
                        isActive: controller.isActive,
                        isNewProduct: controller.isNewProduct,
                        onChangedIsActive: (value) {
                          controller.setActive(value);
                        },
                        onChangedIsNewProduct: (value) {
                          controller.setNewProduct(value);
                        },
                        isFeatureProduct: controller.isFeatured,
                        onChangedIsisFeatured: (value) {
                          controller.setFeatured(value);
                        },
                      ),
                      BuildMediaTabProductDetails(
                        isDarkMode: widget.isDarkMode,
                        onPressedEditImage: () {
                          controller.switchMainImage(
                            context,
                            widget.isDarkMode,
                          );
                        },
                        itemImageCount: controller.productImages.length,
                        isEditing: controller.isEditing,
                        productImages: controller.productImages,
                        mainImage: controller
                            .productDetails!
                            .product!
                            .itemsImageURl
                            .toString(),
                      ),
                      GetBuilder<AddItemControllerImp>(
                        builder: (controllerAddItem) {
                          return BuildAttributesTabProductDetails(
                            isDarkMode: widget.isDarkMode,
                            isEditing: controller.isEditing,
                            newColorController: controller.newColorNameController,
                            newColorCodeController:
                                controller.newColorCodeController,
                            newSizeController: controller.newSizeNameController,
                            onPressedAddNewColor: controller.addNewColor,
                            onPressedAddNewSize: controller.addNewSize,
                            controller: controller,
                            availableColorsList:
                            controllerAddItem.availableColorsList,

                            availableSizesList:
                            controllerAddItem.availableSizesList,
                          );
                        }
                      ),
                      BuildPricingTabProductDetails(
                        isDarkMode: widget.isDarkMode,
                        isEditing: controller.isEditing,
                        priceController: controller.priceController,
                        discountController: controller.discountController,
                        stockController: controller.stockController,
                        countOfReviews:
                            controller.productDetails!.rating?.totalRatings
                                .toString() ??
                            '0',
                        superPriceController: controller.superPriceController,
                        countSuperPriceController:
                            controller.countSuperPriceController,
                      ),
                    ],
                  ),
                ),
                // Footer
                BuildFooterProductDetails(
                  isDarkMode: widget.isDarkMode,
                  onPressedDeleteProduct: () {},
                  onPressedSaveProduct: () {
                    controller.updateProduct(widget.isDarkMode, context);
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
