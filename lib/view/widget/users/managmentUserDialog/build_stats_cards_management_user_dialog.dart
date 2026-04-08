import 'package:adminluxeaura/controller/users_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/users/managmentUserDialog/build_stat_card_management_user_dialog.dart';
import 'package:flutter/material.dart';

class BuildStatsCardsManagementUserDialog extends StatelessWidget {
  final UsersManagementControllerImp controller ;
  final bool isDarkMode ;
  const BuildStatsCardsManagementUserDialog({super.key, required this.controller, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isDarkMode ? Colors.white12 : Colors.grey[200]!,
          ),
        ),
      ),
      child: Row(
        children: [
          BuildStatCardManagementUserDialog(
            title: 'إجمالي المستخدمين',
            value: controller.totalUsers.toString(),
            icon: Icons.people_alt_outlined,
            color: AppColor.primaryColor, isDarkMode: isDarkMode,
          ),
          const SizedBox(width: 12),
          BuildStatCardManagementUserDialog(
            title: 'نشطين',
            value: controller.activeUsers.toString(),
            icon: Icons.check_circle_outline,
            color: AppColor.secondaryColor, isDarkMode: isDarkMode,
          ),
          const SizedBox(width: 12),
          BuildStatCardManagementUserDialog(
            title: 'محظورين',
            value: controller.blockedUsers.toString(),
            icon: Icons.block,
            color: AppColor.dangerColor, isDarkMode: isDarkMode,
          ),
          const SizedBox(width: 12),
          BuildStatCardManagementUserDialog(
            title: 'غير مفعلين',
            value: controller.unapprovedUsers.toString(),
            icon: Icons.pending_outlined,
            color: AppColor.accentColor, isDarkMode: isDarkMode,
          ),
        ],
      ),
    );
  }
}
