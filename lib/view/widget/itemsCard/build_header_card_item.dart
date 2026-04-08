import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/item_model.dart';
import 'package:flutter/material.dart';

class BuildHeaderCardItem extends StatelessWidget {
  final ProductModel product;
  final bool isDarkMode ;

  const BuildHeaderCardItem({super.key, required this.product, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          // Status Badges
          Expanded(
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                // Active/Inactive Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: product.isActive
                        ? AppColor.secondaryColor.withValues(alpha :isDarkMode ? 0.3 : 0.1)
                        : AppColor.dangerColor.withValues(alpha :isDarkMode ? 0.3 : 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                       product.isActive ? Icons.check_circle : Icons.block,
                        size: 12,
                        color: product.isActive ? AppColor.secondaryColor : AppColor.dangerColor,
                      ),
                      const SizedBox(width: 4),
                      Text(
                       product.isActive ? 'نشط' : 'متوقف',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: product.isActive ? AppColor.secondaryColor : AppColor.dangerColor,
                        ),
                      ),
                    ],
                  ),
                ),

                // New Product Badge
                if (product.isNewProduct)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColor.accentColor.withValues(alpha :isDarkMode ? 0.3 : 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.new_releases,
                          size: 12,
                          color: AppColor.accentColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'جديد',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppColor.accentColor,
                          ),
                        ),
                      ],
                    ),
                  ),

                // Stock Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: product.itemsCount > 10
                        ? AppColor.secondaryColor.withValues(alpha :isDarkMode ? 0.3 : 0.1)
                        : product.itemsCount > 0
                        ? AppColor.accentColor.withValues(alpha :isDarkMode ? 0.3 : 0.1)
                        : AppColor.dangerColor.withValues(alpha :isDarkMode ? 0.3 : 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                       product.itemsCount > 10
                            ? Icons.inventory_2
                            : product.itemsCount > 0
                            ? Icons.inventory
                            : Icons.error_outline,
                        size: 12,
                        color:product.itemsCount > 10
                            ? AppColor.secondaryColor
                            : product.itemsCount > 0
                            ? AppColor.accentColor
                            : AppColor.dangerColor,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${product.itemsCount}',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: product.itemsCount > 10
                              ? AppColor.secondaryColor
                              : product.itemsCount > 0
                              ? AppColor.accentColor
                              : AppColor.dangerColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
