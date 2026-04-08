import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildTabBarOrderDetails extends StatelessWidget {
  final bool isDarkMode ;
  final TabController tabController ;
  const BuildTabBarOrderDetails({super.key, required this.isDarkMode, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[900] : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDarkMode ? Colors.grey[800]! : Colors.grey[100]!,
          ),
          bottom: BorderSide(
            color: isDarkMode ? Colors.grey[800]! : Colors.grey[100]!,
          ),
        ),
      ),
      child: TabBar(
        controller: tabController,
        labelColor: AppColor.primaryColor,
        unselectedLabelColor: isDarkMode
            ? Colors.grey[400]
            : AppColor.grey,
        indicator: BoxDecoration(
          color: AppColor.primaryColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        indicatorPadding: const EdgeInsets.all(8),
        indicatorSize: TabBarIndicatorSize.tab,
        tabs: const [
          Tab(icon: Icon(Icons.shopping_basket_outlined), text: 'المنتجات'),
          Tab(icon: Icon(Icons.summarize_outlined), text: 'الملخص'),
        ],
      ),
    );
  }
}
