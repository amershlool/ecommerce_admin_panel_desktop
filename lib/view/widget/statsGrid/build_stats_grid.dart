import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/statsGrid/build_stat_card.dart';
import 'package:flutter/material.dart';

class BuildStatsGrid extends StatelessWidget {
  final String totalRevenue ;
  final String totalOrders ;
  final String totalProducts ;
  final String totalCustomers ;
  const BuildStatsGrid({super.key, required this.totalRevenue, required this.totalOrders, required this.totalProducts, required this.totalCustomers});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 4,
        childAspectRatio:  4.0 ,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          BuildStatCard(title: 'إجمالي الإيرادات', value:  '\$$totalRevenue', icon: Icons.attach_money, color: AppColor.primaryColor, trendIcon: Icons.trending_up, trendColor: Colors.green),
          BuildStatCard(title: 'الطلبات الكلية', value: totalOrders,  icon: Icons.shopping_cart, color: AppColor.secondaryColor, trendIcon: Icons.trending_up, trendColor: Colors.green),
          BuildStatCard(title: 'المنتجات', value: totalProducts,  icon: Icons.inventory_2, color: AppColor.accentColor, trendIcon: Icons.inventory, trendColor: Colors.orange),
          BuildStatCard(title: 'العملاء', value: totalCustomers,  icon: Icons.people, color: Colors.blue, trendIcon: Icons.person_add, trendColor: Colors.blue),
        ],
      ),
    );
  }
}
