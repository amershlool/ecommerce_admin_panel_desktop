import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/users/build_stat_card_customers_tab.dart';
import 'package:flutter/material.dart';

class BuildStatsCardsCustomersTab extends StatelessWidget {
  final bool isDarkMode ;
  final String totalCustomers ;
  final String activeCustomers ;
  final String unActiveCustomers ;
  final String blockedCustomers ;
  final String newCustomersThisMonth ;
  const BuildStatsCardsCustomersTab({super.key, required this.isDarkMode, required this.totalCustomers, required this.activeCustomers, required this.blockedCustomers, required this.newCustomersThisMonth, required this.unActiveCustomers});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        BuildStatCardCustomersTab(
          title: 'إجمالي العملاء',
          value: totalCustomers,
          icon: Icons.people_alt_outlined,
          color: AppColor.primaryColor, isDarkMode: isDarkMode,
        ),
        const SizedBox(width: 12),
        BuildStatCardCustomersTab(
          title: 'عملاء نشطين',
          value: activeCustomers,
          icon: Icons.check_circle_outline,
          color: AppColor.secondaryColor, isDarkMode: isDarkMode,
        ),
        const SizedBox(width: 12),
        BuildStatCardCustomersTab(
          title: 'عملاء غير نشطين',
          value: unActiveCustomers,
          icon: Icons.pause_circle_outline,
          color: Colors.orange, isDarkMode: isDarkMode,
        ),
        const SizedBox(width: 12),
        BuildStatCardCustomersTab(
          title: 'عملاء محظورين',
          value: blockedCustomers,
          icon: Icons.block,
          color: AppColor.dangerColor, isDarkMode: isDarkMode,
        ),
        const SizedBox(width: 12),
        BuildStatCardCustomersTab(
          title: 'جدد هذا الشهر',
          value: newCustomersThisMonth,
          icon: Icons.new_releases_outlined,
          color: AppColor.accentColor, isDarkMode: isDarkMode,
        ),
      ],
    );
  }
}
