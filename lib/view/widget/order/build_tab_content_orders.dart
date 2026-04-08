import 'package:adminluxeaura/controller/orders_controller.dart';
import 'package:adminluxeaura/view/widget/order/build_orders_list_tab_bar.dart';
import 'package:flutter/material.dart';

class BuildTabContentOrders extends StatelessWidget {
  final TabController tabController ;
 final OrdersController ordersController ;
  final bool isDarkMode ;
  const BuildTabContentOrders({super.key, required this.tabController, required this.isDarkMode, required this.ordersController});

  @override
  Widget build(BuildContext context) {
   return Expanded(
      child: TabBarView(
        controller: tabController,
        children: [
          BuildOrdersListTabBar(status: 'الكل',ordersController:  ordersController,isDarkMode: isDarkMode),
          BuildOrdersListTabBar(status:'في انتظار الموافقة',ordersController:  ordersController,isDarkMode: isDarkMode),
          BuildOrdersListTabBar(status:'قيد التنفيذ', ordersController:  ordersController,isDarkMode: isDarkMode),
          BuildOrdersListTabBar(status:'في الطريق', ordersController:  ordersController,isDarkMode: isDarkMode),
          BuildOrdersListTabBar(status:'تم الاستلام', ordersController:  ordersController,isDarkMode: isDarkMode),
          BuildOrdersListTabBar(status:'ملغية', ordersController:  ordersController,isDarkMode: isDarkMode),
        ],
      ),
    );
  }
}
