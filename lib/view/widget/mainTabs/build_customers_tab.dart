import 'package:adminluxeaura/controller/users_controller.dart';
import 'package:adminluxeaura/view/widget/users/build_header_customer_tab.dart';
import 'package:adminluxeaura/view/widget/users/build_list_customers_tab.dart';
import 'package:adminluxeaura/view/widget/users/build_stats_cards_customers_tab.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildCustomersTab extends StatefulWidget {
  final bool isDarkMode;

  const BuildCustomersTab({super.key, required this.isDarkMode});

  @override
  State<BuildCustomersTab> createState() => _BuildCustomersTabState();
}

class _BuildCustomersTabState extends State<BuildCustomersTab> {

  String searchQuery = '';
  String currentFilter = 'all';





  @override
  Widget build(BuildContext context) {
    return GetBuilder<UsersManagementControllerImp>(
      builder: (controller) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            BuildHeaderCustomerTab(
              isDarkMode: widget.isDarkMode,
              onChangedSearch: (value) {
                controller.searchUsers(value);
              },
              currentFilter: controller.currentFilter,
              onChangedFiltered: (value) {
                if (value != null) {
                  controller.filterUsers(value);
                }
              },
            ),

            // Stats Cards
            BuildStatsCardsCustomersTab(
              isDarkMode: widget.isDarkMode,
              totalCustomers: controller.totalUsers.toString(),
              activeCustomers: controller.activeUsers.toString(),
              blockedCustomers: controller.blockedUsers.toString(),
              newCustomersThisMonth: controller.newUsersThisMonth.toString(),
              unActiveCustomers: controller.unapprovedUsers.toString(),
            ),
            const SizedBox(height: 24),

            // Customers List
            BuildListCustomersTab(
              isDarkMode: widget.isDarkMode,
              filteredCustomers: controller.filteredUsersList,
              countOrders: "152",
              totalSpent: "25.25",
            ),
            SizedBox(height: 50,)
          ],
        );
      },
    );
  }




}
