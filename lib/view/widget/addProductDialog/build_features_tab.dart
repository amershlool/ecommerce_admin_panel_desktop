import 'package:adminluxeaura/controller/add_item_controller.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/build_custom_feature_input.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/build_feature_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildFeaturesTab extends StatelessWidget {
  final bool isDarkMode;

  const BuildFeaturesTab({
    super.key,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AddItemControllerImp>();

    return GetBuilder<AddItemControllerImp>(
        builder: (controller) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ميزات المنتج',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? Colors.white : Colors.grey[800],
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  'حدد الميزات التي تنطبق على المنتج',
                  style: TextStyle(
                    fontSize: 14,
                    color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),

                const SizedBox(height: 20),

                // شبكة الميزات
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 3,
                  ),
                  itemCount: controller.productFeatures.length,
                  itemBuilder: (context, index) {
                    String feature = controller.productFeatures.keys.elementAt(index);
                    bool isSelected = controller.productFeatures[feature]!;

                    return BuildFeatureCard(
                      feature: feature,
                      isSelected: isSelected,
                      index: index,
                      isDarkMode: isDarkMode,
                      onChanged: (value) {
                        controller.toggleFeature(feature, value);
                      },
                    );
                  },
                ),

                const SizedBox(height: 20),

                // إضافة ميزة مخصصة
                BuildCustomFeatureInput(
                  customFeatureController: controller.mainItemCustomFeatureController,
                  isDarkMode: isDarkMode,
                  onAddFeature: (feature) {
                    controller.addCustomFeature(feature);
                  },
                ),
              ],
            ),
          );
        }
    );
  }
}