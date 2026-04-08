import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/order/details/build_quick_stat_tab_product_order_details.dart';
import 'package:flutter/material.dart';

class BuildQuickStatsTabProductOrderDetails extends StatelessWidget {
  final bool isDarkMode ;
  final double  orderTotal;
  final int  totalProductsCount;
  final double  orderSavings ;
  const BuildQuickStatsTabProductOrderDetails({super.key, required this.isDarkMode, required this.orderTotal, required this.totalProductsCount, required this.orderSavings});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColor.primaryColor.withValues(alpha: 0.1),
            Colors.blue.withValues(alpha: 0.05),
          ],
        ),
        border: Border.all(color: AppColor.primaryColor.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          BuildQuickStatTabProductOrderDetails(
            title: 'متوسط السعر',
            value:
            '${(orderTotal / totalProductsCount).toStringAsFixed(2)} JD',
            icon: Icons.attach_money, isDarkMode: isDarkMode,
          ),
          BuildQuickStatTabProductOrderDetails(
            title: 'إجمالي التوفير',
            value: '${orderSavings.toStringAsFixed(2)} JD',
            icon: Icons.savings, isDarkMode: isDarkMode,
          ),
          BuildQuickStatTabProductOrderDetails(
            title: 'المنتجات',
            value: '$totalProductsCount',
            icon: Icons.shopping_bag, isDarkMode: isDarkMode,
          ),
        ],
      ),
    );
  }
}
