import 'package:adminluxeaura/controller/users_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/users_model.dart';
import 'package:adminluxeaura/view/widget/users/managmentUserDialog/build_status_badge_management_user_dialog.dart';
import 'package:flutter/material.dart';

class BuildUserRowManagementUserDialog extends StatelessWidget {
  final UsersManagementControllerImp controller ;
  final UsersModel user ;
  final bool isDarkMode ;
  final TabController tabController ;
  const BuildUserRowManagementUserDialog({super.key, required this.controller, required this.user, required this.isDarkMode, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.white10 : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isDarkMode ? Colors.white24 : Colors.grey[200]!,
        ),
      ),
      child: Row(
        children: [
          // User Avatar & Name
          Expanded(
            flex: 2,
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColor.primaryColor.withValues(alpha: 0.1),
                  child: Icon(
                    Icons.person,
                    color: AppColor.primaryColor,
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.usersName ?? 'بدون اسم',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                    Text(
                      'ID: ${user.usersId}',
                      style: TextStyle(
                        fontSize: 12,
                        color: isDarkMode ? Colors.white60 : Colors
                            .grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Contact Info
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.usersEmail ?? 'لا يوجد بريد',
                  style: TextStyle(
                    fontSize: 12,
                    color: isDarkMode ? Colors.white : Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  user.usersPhone ?? 'لا يوجد هاتف',
                  style: TextStyle(
                    fontSize: 12,
                    color: isDarkMode ? Colors.white70 : Colors
                        .grey[600],
                  ),
                ),
              ],
            ),
          ),

          // Status
          Expanded(
            flex: 1,
            child:
            BuildStatusBadgeManagementUserDialog( user: user,),

          ),

          // Registration Date
          Expanded(
            flex: 1,
            child: Text(
              controller.formatDate(user.usersCreate ?? ''),
              style: TextStyle(
                fontSize: 12,
                color: isDarkMode ? Colors.white70 : Colors.grey[600],
              ),
            ),
          ),

          // Actions
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Edit
                IconButton(
                  onPressed: () {
                    controller.editUser(user.usersId!);
                    tabController.animateTo(1);
                  },
                  icon: Icon(
                    Icons.edit,
                    color: AppColor.accentColor,
                    size: 18,
                  ),
                  tooltip: 'تعديل',
                ),

                // Toggle Status
                IconButton(
                  onPressed: () => controller.toggleUserStatus(user.usersId!),
                  icon: Icon(
                    user.usersApprove == 1 ? Icons.toggle_on : Icons.toggle_off,
                    color: user.usersApprove == 1
                        ? AppColor.secondaryColor
                        : Colors.grey,
                    size: 24,
                  ),
                  tooltip: user.usersApprove == 1 ? 'تعطيل' : 'تفعيل',
                ),

                // Block/Unblock
                if (user.isBlock == 0)
                  IconButton(
                    onPressed: () => controller.blockUser(user.usersId!),
                    icon: Icon(
                      Icons.block,
                      color: AppColor.dangerColor,
                      size: 18,
                    ),
                    tooltip: 'حظر',
                  )
                else
                  IconButton(
                    onPressed: () => controller.unblockUser(user.usersId!),
                    icon: Icon(
                      Icons.lock_open,
                      color: AppColor.secondaryColor,
                      size: 18,
                    ),
                    tooltip: 'إلغاء الحظر',
                  ),

                // Reset Password
                IconButton(
                  onPressed: () => controller.resetUserPassword(user.usersId!),
                  icon: Icon(
                    Icons.key,
                    color: AppColor.primaryColor,
                    size: 18,
                  ),
                  tooltip: 'إعادة تعيين كلمة المرور',
                ),

                // Delete
                IconButton(
                  onPressed: () => controller.deleteUser(user.usersId!),
                  icon: Icon(
                    Icons.delete_outline,
                    color: AppColor.dangerColor,
                    size: 18,
                  ),
                  tooltip: 'حذف',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
