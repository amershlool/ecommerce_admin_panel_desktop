import 'package:adminluxeaura/controller/users_controller.dart';
import 'package:adminluxeaura/view/widget/users/managmentUserDialog/build_add_edit_user_tab_management_user_dialog.dart';
import 'package:adminluxeaura/view/widget/users/managmentUserDialog/build_users_list_tab_management_user_dialog.dart';
import 'package:flutter/material.dart';

class BuildContentManagementUserDialog extends StatelessWidget {
  final TabController? tabController ;
  final  UsersManagementControllerImp controller ;
  final bool isDarkMode ;

  const BuildContentManagementUserDialog({super.key,required this.tabController, required this.controller, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
   return Expanded(
      child: TabBarView(
        controller: tabController,
        children: [
          // Users List Tab
          BuildUsersListTabManagementUserDialog(controller: controller, isDarkMode: isDarkMode, tabController: tabController!),

          // Add/Edit User Tab
          BuildAddEditUserTabManagementUserDialog(controller: controller, isDarkMode: isDarkMode, tabController: tabController!),
        ],
      ),
    );
  }
}
