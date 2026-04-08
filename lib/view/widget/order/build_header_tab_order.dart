import 'package:adminluxeaura/controller/orders_controller.dart';
import 'package:adminluxeaura/view/widget/order/build_statistics_cards_orders.dart';
import 'package:flutter/material.dart';

class BuildHeaderTabOrder extends StatelessWidget {
  final OrdersController ordersController ;
  final bool isDarkMode ;
  const BuildHeaderTabOrder({super.key, required this.ordersController, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: 5,right: 20,left: 20),
      child: Column(
        children: [
          BuildStatisticsCardsOrders( ordersController: ordersController, isDarkMode: isDarkMode,),
        ],
      ),
    );

  }
}
