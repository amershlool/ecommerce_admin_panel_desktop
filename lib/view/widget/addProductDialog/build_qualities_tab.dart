import 'package:adminluxeaura/controller/add_item_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/build_colors_tab.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/build_sizes_tab.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildQualitiesTab extends StatelessWidget {
  final bool isDarkMode;

  const BuildQualitiesTab({
    super.key,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AddItemControllerImp>();

    return Column(
      children: [
        TabBar(
          controller: controller.tabControllerSecond,
          isScrollable: false,
          indicatorSize: TabBarIndicatorSize.label,
          indicatorColor: AppColor.primaryColor,
          labelColor: AppColor.primaryColor,
          unselectedLabelColor: isDarkMode
              ? Colors.grey[400]
              : Colors.grey[600],
          tabs: const [
            Tab(icon: Icon(Icons.info, size: 20), text: 'الالوان'),
            Tab(
              icon: Icon(Icons.featured_play_list, size: 20),
              text: 'المقاسات',
            ),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: controller.tabControllerSecond,
            children: [
              GetBuilder<AddItemControllerImp>(
                  builder: (controller) {
                    return
                      BuildColorsTab(
                        isDarkMode: isDarkMode,
                        colorNameController: controller.mainItemColorNameController,
                        colorHexController: controller.mainItemColorHexController,
                        availableColors: controller.availableColorsList,
                        selectedColor: controller.selectedColor,
                        onAddColor: (name, hex) => controller.addNewColorViaAPI(name, hex),
                        onRemoveColor: (index) => controller.deleteColorByIndex(index),
                        onSelectColor: (index) => controller.toggleColorSelectionByIndex(index),
                        isLoadingColors: controller.isLoadingColors,
                        isAddingColor: controller.isAddingColor,
                      );                  }
              ),
              GetBuilder<AddItemControllerImp>(
                  builder: (controller) {
                    return
                      BuildSizesTab(
                        isDarkMode: isDarkMode,
                        sizeNameController: controller.mainItemSizeNameController,
                        availableSizes: controller.availableSizesList,
                        selectedSize: controller.selectedSize, // 🔴 MODIFIED: مقاس واحد فقط
                        onAddSize: (name) => controller.addNewSizeViaAPI(name),
                        onRemoveSize: (index) => controller.deleteSizeByIndex(index),
                        onSelectSize: (index) => controller.toggleSizeSelectionByIndex(index), // 🔴 استخدام الدالة الجديدة
                        isLoadingSizes: controller.isLoadingSizes, // 🔴 NEW
                        isAddingSize: controller.isAddingSize,    // 🔴 NEW
                      );                  }
              ),
            ],
          ),
        ),
      ],
    );
  }
}