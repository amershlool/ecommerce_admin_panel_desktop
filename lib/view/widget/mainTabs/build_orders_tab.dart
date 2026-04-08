import 'package:adminluxeaura/controller/orders_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/order/build_header_tab_order.dart';
import 'package:adminluxeaura/view/widget/order/build_name_tab_bar_orders.dart';
import 'package:adminluxeaura/view/widget/order/build_tab_content_orders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class OrdersTab extends StatefulWidget {
  final bool isDarkMode;

  const OrdersTab({super.key, required this.isDarkMode});

  @override
  State<OrdersTab> createState() => _OrdersTabState();
}

class _OrdersTabState extends State<OrdersTab>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final OrdersController _controller = Get.put(OrdersController());

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
    _tabController.addListener(_handleTabChange);
  }

  void _handleTabChange() {
    if (_tabController.index != _controller.selectedTabIndex) {
      _controller.changeTab(_tabController.index);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OrdersController>(
      builder: (ordersController) {
        return Scaffold(
          backgroundColor: widget.isDarkMode
              ? Colors.grey[900]
              : AppColor.background,
          appBar: AppBar(
            title: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'إدارة الطلبات',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: widget.isDarkMode ? Colors.white : Colors.grey[800],
                ),
              ),
            ),
            actions: [
              SizedBox(
                width: 500,
                child: TextField(
                  decoration: InputDecoration(
                    hintText:
                        'Search by name, order number, or phone number ....',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    contentPadding: EdgeInsets.symmetric(vertical: 0),
                  ),
                  onChanged: ordersController.searchOrders,
                ),
              ),
              IconButton(
                icon: Icon(Icons.refresh, color: AppColor.primaryColor),
                onPressed: ordersController.refreshData,
              ),
            ],
          ),
          body: Column(
            children: [
              // Header with Statistics
              BuildHeaderTabOrder(
                ordersController: ordersController,
                isDarkMode: widget.isDarkMode,
              ),

              // Tab Bar
              BuildNameTabBarOrders(
                isDarkMode: widget.isDarkMode,
                ordersController: ordersController,
                tabController: _tabController,
              ),

              // Tab Content
              BuildTabContentOrders(
                tabController: _tabController,
                isDarkMode: widget.isDarkMode,
                ordersController: ordersController,
              ),
            ],
          ),
        );
      },
    );
  }
}
