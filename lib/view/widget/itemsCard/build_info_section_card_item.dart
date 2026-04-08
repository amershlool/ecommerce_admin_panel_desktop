import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/item_model.dart';
import 'package:flutter/material.dart';

class BuildInfoSectionCardItem extends StatelessWidget {
  final ProductModel product ;
  final bool isDarkMode ;
  const BuildInfoSectionCardItem({super.key, required this.product, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Product Name
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.itemsNameAr,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: isDarkMode ? Colors.white : AppColor.black,
                    overflow: TextOverflow.ellipsis,
                  ),
                  maxLines: 1,
                ),
                const SizedBox(height: 2),
                Text(
                  product.itemsNameEn,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.white70 : AppColor.grey,
                    overflow: TextOverflow.ellipsis,
                  ),
                  maxLines: 1,
                ),
              ],
            ),

            // Category
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColor.primaryColor.withValues(alpha:isDarkMode ? 0.2 : 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,

                    children: [
                      Icon(
                        Icons.category,
                        size: 12,
                        color: AppColor.primaryColor,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        product.categoriesNameAr,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: AppColor.primaryColor,
                        ),
                      ),

                    ],),

                  Text(
                    product.categoriesNameEn,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: AppColor.primaryColor,
                    ),
                  ),

                ],
              ),
            ),

            // Price Section
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (product.hasDiscount)
                  Row(
                    children: [
                      Text(
                        '${product.originalPrice} JD',
                        style: TextStyle(
                          fontSize: 11,
                          color: isDarkMode ? Colors.white60 : AppColor.grey,
                          decoration: TextDecoration.lineThrough,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColor.dangerColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'JD${product.discountAmount.toStringAsFixed(2)}   توفير ',
                          style: TextStyle(
                            fontSize: 10,
                            color: AppColor.dangerColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),

                Text(
                  '${product.formattedPrice} JD',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? Colors.white : AppColor.primaryColor,
                  ),
                ),
              ],
            ),

            // Rating and Reviews
            Row(
              mainAxisAlignment:  MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColor.accentColor.withValues(alpha: isDarkMode ? 0.2 : 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.star,
                        size: 12,
                        color: AppColor.accentColor,
                      ),
                      const SizedBox(width: 4),
                      Text(
                       "${product.rating}",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: AppColor.accentColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '(${product.itemReviewCount} views)',
                  style: TextStyle(
                    fontSize: 10,
                    color: isDarkMode ? Colors.white60 : AppColor.grey,
                  ),
                ),
              ],
            ),

            // Created Date
            Row(
              children: [
                Icon(
                  Icons.calendar_today,
                  size: 12,
                  color:isDarkMode ? Colors.white60 : AppColor.dangerColor,
                ),
                const SizedBox(width: 4),
                Text(
                  product.formattedDate,
                  style: TextStyle(
                    fontSize: 10,
                    color: isDarkMode ? Colors.white60 : AppColor.grey,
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
