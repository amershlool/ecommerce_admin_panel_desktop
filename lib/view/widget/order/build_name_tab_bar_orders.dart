import 'package:adminluxeaura/controller/orders_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/order/build_tab_item_order.dart';
import 'package:flutter/material.dart';

class BuildNameTabBarOrders extends StatelessWidget {
  final bool isDarkMode ;
  final TabController? tabController ;
  final OrdersController ordersController ;
  const BuildNameTabBarOrders({super.key, required this.isDarkMode,required this.tabController, required this.ordersController});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: isDarkMode ? Colors.grey[900] : Colors.white,
      child: TabBar(
        controller: tabController,
        isScrollable: true,
        labelColor: AppColor.primaryColor,
        unselectedLabelColor: isDarkMode ? Colors.grey[400] : AppColor.grey,
        indicatorColor: AppColor.primaryColor,
        indicatorWeight: 3,
        tabs: [
          BuildTabItemOrder(label:  'الكل',icon:  Icons.all_inbox),
          BuildTabItemOrder(label:'في انتظار',icon: Icons.access_time, badgeCount: ordersController.orderCountsByStatus['في انتظار الموافقة']),
          BuildTabItemOrder(label:'قيد التنفيذ',icon: Icons.build, badgeCount: ordersController.orderCountsByStatus['قيد التنفيذ']),
          BuildTabItemOrder(label:'في الطريق',icon: Icons.delivery_dining, badgeCount: ordersController.orderCountsByStatus['في الطريق']),
          BuildTabItemOrder(label:'مكتملة',icon: Icons.check_circle, badgeCount: ordersController.orderCountsByStatus['تم الاستلام']),
          BuildTabItemOrder(label:'ملغية', icon: Icons.cancel, badgeCount: ordersController.orderCountsByStatus['ملغية']),
        ],
      ),
    );
  }
}
