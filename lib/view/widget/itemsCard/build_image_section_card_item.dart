import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/item_model.dart';
import 'package:adminluxeaura/linkapi.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class BuildImageSectionCardItem extends StatelessWidget {
  final bool isDarkMode ;
  final ProductModel product ;
  const BuildImageSectionCardItem({super.key, required this.isDarkMode, required this.product});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Main Product Image
        Container(
          height: 140,
          margin: const EdgeInsets.symmetric(horizontal: 12),
          child: Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: "${AppLink.imageItems}/${product.itemsImageUrl}",
                fit: BoxFit.contain,
                width: 200,
                placeholder: (context, url) => Center(
                  child: Container(
                    width: 40,
                    height: 40,
                    padding: const EdgeInsets.all(8),
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColor.primaryColor,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Center(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColor.primaryColor.withValues(alpha: 0.1),
                          AppColor.secondaryColor.withValues(alpha: 0.1),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: const Icon(
                      Icons.shopping_bag_outlined,
                      size: 50,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

        // Discount Badge
        if (product.hasDiscount)
          Positioned(
            top: 12,
            left: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColor.coldOrange,
                    AppColor.hotRed,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(
                product.discountPercentage,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),

        // Brand Badge
        if (product.itemBrand.isNotEmpty)
          Positioned(
            top: 12,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.black54 : Colors.white70,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Text(
                product.itemBrand,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: isDarkMode ? Colors.white : AppColor.black,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
