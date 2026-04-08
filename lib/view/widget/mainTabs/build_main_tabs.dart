import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildMainTabs extends StatelessWidget {
  final TabController mainTabController;
  final bool isDarkMode ;

  const BuildMainTabs({super.key, required this.mainTabController,  this.isDarkMode =false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: 50,
        child: TabBar(
          controller: mainTabController,
          isScrollable: false,
          indicatorSize: TabBarIndicatorSize.tab,
          indicator: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColor.primaryColor, Colors.purple.shade600],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          labelColor: Colors.white,
          unselectedLabelColor: isDarkMode ? Colors.grey[400] : Colors.grey[600],
          tabs: const [
            Tab(
              icon: Icon(Icons.dashboard, size: 20),
              text: 'Dashboard',
            ),
            Tab(
              icon: Icon(Icons.inventory_2, size: 20),
              text: 'Products',
            ),
            Tab(
              icon: Icon(Icons.shopping_cart, size: 20),
              text: 'Orders',
            ),
            Tab(
              icon: Icon(Icons.people, size: 20),
              text: 'Customers',
            ),
            Tab(
              icon: Icon(Icons.campaign, size: 20),
              text: 'Marketing',
            ),
            Tab(
              icon: Icon(Icons.settings, size: 20),
              text: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}
