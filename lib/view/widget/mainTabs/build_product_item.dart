import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildProductItem extends StatelessWidget {
  final bool isDarkMode;

  final Map<String, dynamic> product;

  const BuildProductItem({
    super.key,
    this.isDarkMode = false,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[700] : Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.shopping_bag,
              color: Colors.purple,
              size: 20,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product['name'],
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isDarkMode ? Colors.white : Colors.grey[800],
                  ),
                ),
                Text(
                  product['category'],
                  style: TextStyle(
                    fontSize: 12,
                    color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${product['sales']} مبيع',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.grey[800],
                ),
              ),
              Text(
                'المخزون: ${product['stock']}',
                style: TextStyle(
                  fontSize: 11,
                  color: product['stock'] < 20
                      ? AppColor.dangerColor
                      : (isDarkMode ? Colors.grey[500] : Colors.grey[500]),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
