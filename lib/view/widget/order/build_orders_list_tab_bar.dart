import 'package:adminluxeaura/controller/orders_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/order/build_order_card_tab_bar.dart';
import 'package:flutter/material.dart';

class BuildOrdersListTabBar extends StatelessWidget {
  final String status;
  final OrdersController ordersController;
  final bool isDarkMode;

  const BuildOrdersListTabBar({
    super.key,
    required this.status,
    required this.ordersController,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    final orders = ordersController.ordersBySelectedTab;
    if (ordersController.isLoading) {
      return Center(child: CircularProgressIndicator(color: AppColor.primaryColor));
    }
    if (orders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_cart_outlined, size: 80, color: AppColor.grey),
            SizedBox(height: 20),
            Text(
              'لا توجد طلبات',
              style: TextStyle(color: AppColor.grey, fontSize: 18),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: ordersController.refreshData,
      color: AppColor.primaryColor,
      child: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return BuildOrderCardTabBar(order: order,ordersController:  ordersController,isDarkMode: isDarkMode);
        },
      ),
    );
  }
}
