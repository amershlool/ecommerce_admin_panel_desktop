import 'package:adminluxeaura/view/widget/mainTabs/build_activity_feed.dart';
import 'package:adminluxeaura/view/widget/mainTabs/build_recent_customers.dart';
import 'package:adminluxeaura/view/widget/mainTabs/build_recent_orders.dart';
import 'package:adminluxeaura/view/widget/mainTabs/build_top_products.dart';
import 'package:flutter/material.dart';

class BuildDashboardTab extends StatelessWidget {
  final bool isDarkMode;
  final List<Map<String, dynamic>> recentOrders;
  final List<Map<String, dynamic>> topProducts;
  final List<Map<String, dynamic>> recentCustomers;
  final List<Map<String, dynamic>> activities;

  const BuildDashboardTab({
    super.key,
    required this.recentOrders,
    required this.topProducts,
    required this.isDarkMode,
    required this.recentCustomers,
    required this.activities,
  });

  @override
  Widget build(BuildContext context) {
    final ScrollController scrollController = ScrollController();

    return SingleChildScrollView(
      controller: scrollController,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // الطلبات الحديثة والمنتجات الأكثر مبيعاً
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: BuildRecentOrders(recentOrders: recentOrders),
              ),

              const SizedBox(width: 24),

              Expanded(
                flex: 2,
                child: BuildTopProducts(topProducts: topProducts),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // العملاء والنشاط
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: BuildRecentCustomers(
                  isDarkMode: isDarkMode,
                  recentCustomers: recentCustomers,
                ),
              ),

              const SizedBox(width: 24),

              Expanded(
                flex: 1,
                child: BuildActivityFeed(
                  isDarkMode: isDarkMode,
                  activities: activities,
                ),
              ),
            ],
          ),

          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
