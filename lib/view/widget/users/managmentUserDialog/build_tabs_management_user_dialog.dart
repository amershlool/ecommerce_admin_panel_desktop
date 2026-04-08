import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildTabsManagementUserDialog extends StatelessWidget {
  final bool isDarkMode ;
  final TabController?  tabController ;
  const BuildTabsManagementUserDialog({super.key, required this.isDarkMode,required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isDarkMode ? Colors.white12 : Colors.grey[200]!,
          ),
        ),
      ),
      child: TabBar(
        controller: tabController,
        labelColor: AppColor.primaryColor,
        unselectedLabelColor: isDarkMode ? Colors.white60 : Colors
            .grey[600],
        indicatorColor: AppColor.primaryColor,
        indicatorWeight: 1,
        tabs: const [
          Tab(
            icon: Icon(Icons.list_alt),
            text: 'قائمة المستخدمين',
          ),
          Tab(
            icon: Icon(Icons.person_add),
            text: 'إضافة/تعديل مستخدم',
          ),
        ],
      ),
    );
  }
}
