import 'package:adminluxeaura/controller/orders_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/order/build_stat_card_orders_tab.dart';
import 'package:flutter/material.dart';

class BuildStatisticsCardsOrders extends StatelessWidget {
  final OrdersController ordersController ;
  final bool isDarkMode ;

  const BuildStatisticsCardsOrders({super.key, required this.ordersController, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          BuildStatCardOrdersTab(
            title: 'إجمالي الطلبات',
            value: ordersController.statistics.totalOrders.toString(),
            icon: Icons.shopping_cart,
            color: AppColor.primaryColor, ordersController: ordersController, isDarkMode: isDarkMode,
          ),
          SizedBox(width: 10),
          BuildStatCardOrdersTab(
            title: 'قيد الانتظار',
            value: ordersController.statistics.pendingOrders.toString(),
            icon: Icons.access_time,
            color: Colors.orange, ordersController: ordersController, isDarkMode: isDarkMode,
          ),
          SizedBox(width: 10),
          BuildStatCardOrdersTab(
            title: 'قيد التنفيذ',
            value: ordersController.statistics.inProgressOrders.toString(),
            icon: Icons.build,
            color: Colors.blue, ordersController: ordersController, isDarkMode: isDarkMode,
          ),
          SizedBox(width: 10),
          BuildStatCardOrdersTab(
            title: 'الإيرادات اليوم',
            value: '${ordersController.statistics.dailyRevenue.toStringAsFixed(0)} JD',
            icon: Icons.attach_money,
            color: AppColor.secondaryColor, ordersController: ordersController, isDarkMode: isDarkMode,
          ),
        ],
      ),
    );
  }
}
