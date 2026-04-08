import 'package:adminluxeaura/controller/add_item_controller.dart';
import 'package:adminluxeaura/controller/categories_controller.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/build_basic_info_tab.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/build_bottom_buttons.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/build_features_tab.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/build_images_tab.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/build_qualities_tab.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/build_header_add_product.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProfessionalAddProductDialog extends StatelessWidget {
  final bool isDarkMode;
  final ImagePicker picker = ImagePicker();

  ProfessionalAddProductDialog({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    CategoriesController categoriesController = Get.find();

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: Container(
        width: 900,
        height: 700,
        decoration: BoxDecoration(
          color: isDarkMode ? Colors.grey[900] : Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: GetBuilder<AddItemControllerImp>(
          builder: (controller) {
            return Column(
              children: [
                // العنوان وشريط التبويبات
                BuildHeader(
                  isDarkMode: isDarkMode,
                  controller: controller.tabControllerFirst,
                ),

                // محتوى التبويبات
                Expanded(
                  child: TabBarView(
                    controller: controller.tabControllerFirst,
                    children: [
                      BuildBasicInfoTab(
                        keyForm: controller.formKey,
                        isDarkMode: isDarkMode,
                        selectedCategoryId: controller.selectedCategoryId,
                        existingCategories: categoriesController.categories,
                        onCategoryChanged: (int? value) {
                          controller.setCategory(value);
                        },
                        nameArController: controller.mainItemNameArController,
                        nameEnController: controller.mainItemNameEnController,
                        brandController: controller.mainItemBrandController,
                        descriptionArController:
                            controller.mainItemDescArController,
                        descriptionErController:
                            controller.mainItemDescEnController,
                        priceController: controller.mainItemPriceController,
                        discountController:
                            controller.mainItemDiscountController,
                        stockController: controller.mainItemStockController,
                        isActive: controller.isActive,
                        isNewProduct: controller.isNewProduct,
                        isFeatured: controller.isFeatured,
                        onActiveChanged: (value) {
                          controller.isActive = value;
                          controller.update();
                        },
                        onNewProductChanged: (value) {
                          controller.isNewProduct = value;
                          controller.update();
                        },
                        onFeaturedChanged: (value) {
                          controller.isFeatured = value;
                          controller.update();
                        },
                        newCategoryController: null,
                        superPriceController:controller.mainItemSuperPriceController,
                        countSuperPriceController:controller.mainItemCountSuperPriceController,
                      ),
                      BuildQualitiesTab(isDarkMode: isDarkMode),
                      BuildFeaturesTab(isDarkMode: isDarkMode),
                      BuildImagesTab(
                        isDarkMode: isDarkMode,
                        picker: picker,
                        onImagesSelected: (images) {
                          controller.addAdditionalImages(images);
                        },
                        onSetMainImage: (image) {
                          controller.setMainImage(image);
                        },
                        onOpenImageDetails: (index, context) {
                          controller.openImageDetailsDialog(index, context);
                        },
                        onRemoveImage: (index) {
                          controller.removeImage(index);
                        },
                      ),
                    ],
                  ),
                ),

                // الأزرار السفلية
                BuildBottomButtons(
                  isDarkMode: isDarkMode,
                  onPressedSave: () => controller.saveProduct(context),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
