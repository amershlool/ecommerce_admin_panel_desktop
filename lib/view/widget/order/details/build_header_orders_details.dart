import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/orders_model.dart';
import 'package:adminluxeaura/view/widget/order/details/build_main_stats_card_order_details.dart';
import 'package:flutter/material.dart';

class BuildHeaderOrdersDetails extends StatelessWidget {
  final OrdersModel order;
  final bool isDarkMode;
  final double orderDiscount ;
  final double orderSubtotal ;
  final int totalProductsCount ;
  final double totalItems ;
  final double orderTotal ;
  final double orderSavings ;


  const BuildHeaderOrdersDetails({
    super.key,
    required this.order,
    required this.isDarkMode, required this.orderDiscount, required this.orderSubtotal, required this.totalProductsCount, required this.totalItems, required this.orderTotal, required this.orderSavings,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: order.statusColor.withValues(alpha: 0.1),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: order.statusColor,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: order.statusColor.withValues(alpha: 0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      order.statusIcon,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'طلب #${order.ordersId}',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: isDarkMode ? Colors.white : AppColor.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        order.statusText,
                        style: TextStyle(
                          color: order.statusColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        order.formattedDate,
                        style: TextStyle(
                          fontSize: 14,
                          color: isDarkMode ? Colors.grey[400] : AppColor.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              IconButton(
                icon: Icon(
                  Icons.close,
                  size: 24,
                  color: isDarkMode ? Colors.grey[400] : AppColor.grey,
                ),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          const SizedBox(height: 20),
          BuildMainStatsCardOrderDetails(
            order: order,
            isDarkMode: isDarkMode,
            orderDiscount: orderDiscount,
            orderSubtotal: orderSubtotal,
            totalProductsCount: totalProductsCount,
            totalItems: totalItems,
            orderTotal: orderTotal,
            orderSavings: orderSavings,
          ),
        ],
      ),
    );
  }
}
