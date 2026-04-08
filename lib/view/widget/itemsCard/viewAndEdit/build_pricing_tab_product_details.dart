import 'package:adminluxeaura/controller/product_details_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_input_field_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_price_preview_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_section_information_card_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_stock_status_product_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildPricingTabProductDetails extends StatelessWidget {
  final bool isDarkMode;

  final bool isEditing;

  final String countOfReviews ;
  final TextEditingController priceController;
  final TextEditingController superPriceController;
  final TextEditingController countSuperPriceController;
  final TextEditingController discountController;
  final TextEditingController stockController;

  const BuildPricingTabProductDetails({
    super.key,
    required this.isDarkMode,
    required this.isEditing,
    required this.priceController,
    required this.discountController, required this.stockController, required this.countOfReviews, required this.superPriceController, required this.countSuperPriceController,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Pricing Card
            BuildSectionInformationCardProductDetails(
              title: 'التسعير',
              icon: Icons.attach_money,
              isDarkMode: isDarkMode,
              children: [
                Row(
                  children: [
                    Expanded(
                      child:
                      BuildInputFieldProductDetails(
                        textEditingController: priceController,
                        label: 'سعر المنتج',
                        hint: '0.00',
                        icon: Icons.money,
                        prefix: "JD ",
                        isDarkMode: isDarkMode,
                        isEditing: isEditing,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: BuildInputFieldProductDetails(
                        textEditingController: discountController,
                        label: 'نسبة الخصم',
                        hint: '0',
                        icon: Icons.discount,
                        suffix: '%',
                        isDarkMode: isDarkMode,
                        isEditing: isEditing,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                BuildPricePreviewProductDetails(
                  priceController: priceController,
                  discountController: discountController,
                  isDarkMode: isDarkMode,
                ),
              ],
            ),

            const SizedBox(height: 24),
            // Super Pricing Card

            BuildSectionInformationCardProductDetails(
              title: 'اسعار الجملة',
              icon: Icons.attach_money,
              isDarkMode: isDarkMode,
              children: [
                Row(
                  children: [
                    Expanded(
                      child:
                      BuildInputFieldProductDetails(
                        textEditingController: superPriceController,
                        label: 'سعر المنتج للتاجر',
                        hint: '0.00',
                        icon: Icons.money,
                        prefix: "JD ",
                        isDarkMode: isDarkMode,
                        isEditing: isEditing,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: BuildInputFieldProductDetails(
                        textEditingController: countSuperPriceController,
                        label: 'الكمية المطلوبه',
                        hint: '0',
                        icon: Icons.numbers,
                        isDarkMode: isDarkMode,
                        isEditing: isEditing,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Stock Card

            BuildSectionInformationCardProductDetails(
              title: 'المخزون',
              icon: Icons.inventory,
              isDarkMode: isDarkMode,
              children: [
                BuildInputFieldProductDetails(
                  textEditingController: stockController,
                  label: 'الكمية المتوفرة',
                  hint: '0',
                  icon: Icons.numbers, isDarkMode:isDarkMode, isEditing: isEditing,
                ),
                const SizedBox(height: 16),
                GetBuilder<ProductDetailsControllerImp>(
                  builder: (controller) {
                    return BuildStockStatusProductDetails(stockController: stockController);
                  }
                ),
              ],
            ),

            const SizedBox(height: 24),
            // Reviews Card
            BuildSectionInformationCardProductDetails(
              title: 'التقييمات',
              icon: Icons.star,
              isDarkMode: isDarkMode,
              children: [
                Row(
                  children: [
                    Icon(Icons.star, color: AppColor.accentColor, size: 24),
                    const SizedBox(width: 12),
                    Text(
                      'عدد التقييمات: $countOfReviews',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'هذا العدد للمراجعة فقط ولا يمكن تعديله',
                  style: TextStyle(
                    fontSize: 12,
                    color: isDarkMode
                        ? Colors.white60
                        : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
