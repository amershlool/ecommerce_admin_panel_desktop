import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/mainTabs/build_product_item.dart';
import 'package:flutter/material.dart';

class BuildTopProducts extends StatelessWidget {
  final bool isDarkMode ;
  final List<Map<String, dynamic>> topProducts;
  const BuildTopProducts({super.key,  this.isDarkMode = false, required this.topProducts});

  @override
  Widget build(BuildContext context) {
    return       Container(
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[800] : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'المنتجات الأكثر مبيعاً',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isDarkMode ? Colors.white : Colors.grey[800],
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'عرض الكل',
                  style: TextStyle(
                    color: AppColor.primaryColor,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Column(
            children: topProducts.map((product) => BuildProductItem(product: product) ).toList(),
          ),
        ],
      ),
    );

  }
}
