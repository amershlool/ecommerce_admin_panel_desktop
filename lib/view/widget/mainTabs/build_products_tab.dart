import 'package:adminluxeaura/controller/item_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/itemsCard/build_product_card.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/show_add_product_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildProductsTab extends StatelessWidget {
  final bool isDarkMode;
  final TabController? productsTabController;

  const BuildProductsTab({
    super.key,
    required this.isDarkMode,
    required this.productsTabController,
  });

  @override
  Widget build(BuildContext context) {
    final ItemControllerImp itemControllerImp = Get.find();
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // شريط أدوات المنتجات
          Container(
            decoration: BoxDecoration(
              color: isDarkMode ? Colors.grey[800] : Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.only(top: 5, right: 20, left: 20),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'إدارة المنتجات',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isDarkMode ? Colors.white : Colors.grey[800],
                        ),
                      ),
                    ),
                    // زر الإضافة منتج
                    ElevatedButton.icon(
                      onPressed: () {
                        showDialog(
                          context: context,
                          barrierColor: Colors.black54,
                          builder: (context) {
                            return ProfessionalAddProductDialog(
                              isDarkMode: isDarkMode,
                            );
                          },
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.add, size: 20),
                      label: const Text('إضافة منتج جديد'),
                    ),
                  ],
                ),

                // علامات تبويب المنتجات
                GetBuilder<ItemControllerImp>(
                  builder: (controller) {
                    return TabBar(
                      controller: productsTabController,
                      isScrollable: true,
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicatorColor: AppColor.primaryColor,
                      labelColor: AppColor.primaryColor,
                      unselectedLabelColor: isDarkMode
                          ? Colors.grey[400]
                          : Colors.grey[600],
                      tabs:  [
                        Tab(text: 'الكل (${itemControllerImp.data.length})'),
                        Tab(text: 'متوفر (${itemControllerImp.availableProducts.length})'),
                        Tab(text: 'منخفض المخزون (${itemControllerImp.lowStockProducts.length})'),
                        Tab(text: 'غير متوفر (${itemControllerImp.outOfStockProducts.length})'),
                        Tab(text: 'مميز (${itemControllerImp.featuredProducts.length})'),
                        Tab(text: 'متوقفة (${itemControllerImp.inactiveProducts.length})'),
                      ],
                    );
                  }
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),
          SizedBox(
            height: MediaQuery.of(context).size.height,
            child: GetBuilder<ItemControllerImp>(
              builder: (controller) {
                return TabBarView(
                  controller: productsTabController,
                  children: [
                    // كل المنتجات
                    GridView.builder(
                      padding: const EdgeInsets.all(8),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 5,
                        crossAxisSpacing: 2,
                        mainAxisSpacing: 10,
                        mainAxisExtent: 450,
                      ),
                      itemCount: itemControllerImp.data.length,
                      itemBuilder: (context, index) {
                        return ProfessionalProductCard(
                          product: itemControllerImp.data[index],
                          isDarkMode: isDarkMode,
                          onEdit: () {},
                          onDelete: () {},
                          onToggleStatus: () {},
                          onViewDetails: () {},
                          onDuplicate: () {},
                        );
                      },
                    ),
                    // المتوفرة
                    GridView.builder(
                      padding: const EdgeInsets.all(8),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 5,
                        crossAxisSpacing: 2,
                        mainAxisSpacing: 10,
                        mainAxisExtent: 450,
                      ),
                      itemCount: itemControllerImp.availableProducts.length,
                      itemBuilder: (context, index) {
                        return ProfessionalProductCard(
                          product: itemControllerImp.availableProducts[index],
                          isDarkMode: isDarkMode,
                          onEdit: () {},
                          onDelete: () {},
                          onToggleStatus: () {},
                          onViewDetails: () {},
                          onDuplicate: () {},
                        );
                      },
                    ),

                    // منخفض المخزون
                    GridView.builder(
                      padding: const EdgeInsets.all(8),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 5,
                        crossAxisSpacing: 2,
                        mainAxisSpacing: 10,
                        mainAxisExtent: 450,
                      ),
                      itemCount: itemControllerImp.lowStockProducts.length,
                      itemBuilder: (context, index) {
                        return ProfessionalProductCard(
                          product: itemControllerImp.lowStockProducts[index],
                          isDarkMode: isDarkMode,
                          onEdit: () {},
                          onDelete: () {},
                          onToggleStatus: () {},
                          onViewDetails: () {},
                          onDuplicate: () {},
                        );
                      },
                    ),

                    // غير متوفرة
                    GridView.builder(
                      padding: const EdgeInsets.all(8),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 5,
                        crossAxisSpacing: 2,
                        mainAxisSpacing: 10,
                        mainAxisExtent: 450,
                      ),
                      itemCount: itemControllerImp.outOfStockProducts.length,
                      itemBuilder: (context, index) {
                        return ProfessionalProductCard(
                          product: itemControllerImp.outOfStockProducts[index],
                          isDarkMode: isDarkMode,
                          onEdit: () {},
                          onDelete: () {},
                          onToggleStatus: () {},
                          onViewDetails: () {},
                          onDuplicate: () {},
                        );
                      },
                    ),

                    // مميزة
                    GridView.builder(
                      padding: const EdgeInsets.all(8),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 5,
                        crossAxisSpacing: 2,
                        mainAxisSpacing: 10,
                        mainAxisExtent: 450,
                      ),
                      itemCount: itemControllerImp.featuredProducts.length,
                      itemBuilder: (context, index) {
                        return ProfessionalProductCard(
                          product: itemControllerImp.featuredProducts[index],
                          isDarkMode: isDarkMode,
                          onEdit: () {},
                          onDelete: () {},
                          onToggleStatus: () {},
                          onViewDetails: () {},
                          onDuplicate: () {},
                        );
                      },
                    ),
                    // متوقفة
                    GridView.builder(
                      padding: const EdgeInsets.all(8),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 5,
                        crossAxisSpacing: 2,
                        mainAxisSpacing: 10,
                        mainAxisExtent: 450,
                      ),
                      itemCount: itemControllerImp.inactiveProducts.length,
                      itemBuilder: (context, index) {
                        return ProfessionalProductCard(
                          product: itemControllerImp.inactiveProducts[index],
                          isDarkMode: isDarkMode,
                          onEdit: () {},
                          onDelete: () {},
                          onToggleStatus: () {},
                          onViewDetails: () {},
                          onDuplicate: () {},
                        );
                      },
                    ),


                  ],
                );
              }
            ),
          ),
          // شبكة المنتجات
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
