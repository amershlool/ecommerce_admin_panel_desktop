import 'package:adminluxeaura/data/model/orders_details_model.dart';
import 'package:adminluxeaura/view/widget/order/details/build_product_card_order_details.dart';
import 'package:adminluxeaura/view/widget/order/details/build_quick_stats_tab_product_order_details.dart';
import 'package:flutter/material.dart';

class BuildProductsTabOrderDetails extends StatelessWidget {
  final bool isDarkMode;
  final List<OrdersDetailsModel> orderDetails;
  final double orderTotal;
  final int totalProductsCount;
  final double orderSavings;

  const BuildProductsTabOrderDetails({
    super.key,
    required this.isDarkMode,
    required this.orderDetails,
    required this.orderTotal,
    required this.totalProductsCount,
    required this.orderSavings,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          // قائمة المنتجات
          Expanded(
            child: orderDetails.isEmpty
                ? Center(
              child: Text(
                'لا توجد منتجات',
                style: TextStyle(
                  color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
            )
                : ListView.builder(
              itemCount: orderDetails.length,
              itemBuilder: (context, index) {
                return BuildProductCardOrderDetails(
                  isDarkMode: isDarkMode,
                  product: orderDetails[index],
                );
              },
            ),
          ),

          // إحصائيات سريعة
          BuildQuickStatsTabProductOrderDetails(
            isDarkMode: isDarkMode,
            orderTotal: orderTotal,
            totalProductsCount: totalProductsCount,
            orderSavings: orderSavings,
          ),
        ],
      ),
    );
  }
}