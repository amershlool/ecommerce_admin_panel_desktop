import 'package:adminluxeaura/controller/users_controller.dart';
import 'package:adminluxeaura/view/widget/users/managmentUserDialog/build_user_row_management_user_dialog.dart';
import 'package:flutter/material.dart';

class BuildUsersListTabManagementUserDialog extends StatelessWidget {
  final UsersManagementControllerImp controller ;
  final bool isDarkMode ;
  final TabController tabController ;
  const BuildUsersListTabManagementUserDialog({super.key, required this.controller, required this.isDarkMode, required this.tabController});

  @override
  Widget build(BuildContext context) {
    if (controller.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Table Header
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color:isDarkMode ? Colors.white10 : Colors.grey[50],
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Row(
              children: [
                Expanded(flex: 2, child: Text('المستخدم')),
                Expanded(flex: 2, child: Text('معلومات الاتصال')),
                Expanded(flex: 1, child: Text('الحالة')),
                Expanded(flex: 1, child: Text('تاريخ التسجيل')),
                Expanded(flex: 2, child: Text('الإجراءات', textAlign: TextAlign.center)),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // Users List
          Expanded(
            child: ListView.builder(
              itemCount: controller.filteredUsersList.length,
              itemBuilder: (context, index) {
                final user = controller.filteredUsersList[index];
                return BuildUserRowManagementUserDialog(controller: controller, user: user, isDarkMode: isDarkMode, tabController: tabController);
              },
            ),
          ),
        ],
      ),
    );
  }
  }

