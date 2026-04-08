import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildPricePreviewProductDetails extends StatelessWidget {
  final TextEditingController priceController;

  final TextEditingController discountController;

  final bool isDarkMode;

  const BuildPricePreviewProductDetails({
    super.key,
    required this.priceController,
    required this.discountController,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    final price = double.tryParse(priceController.text) ?? 0;
    final discount = int.tryParse(discountController.text) ?? 0;
    final finalPrice = price * (1 - discount / 100);
    final saving = price - finalPrice;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppColor.secondaryColor.withValues(alpha: 0.3),
        ),
        gradient: LinearGradient(
          colors: [
            AppColor.secondaryColor.withValues(alpha: 0.1),
            AppColor.primaryColor.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'السعر النهائي',
                style: TextStyle(
                  fontSize: 14,
                  color: isDarkMode ? Colors.white70 : Colors.grey[600],
                ),
              ),
              Text(
                '\$${finalPrice.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColor.secondaryColor,
                ),
              ),
            ],
          ),
          if (discount > 0)
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'توفير ${saving.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColor.dangerColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '\$${price.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 14,
                    color: isDarkMode ? Colors.white60 : Colors.grey[500],
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
