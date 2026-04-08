import 'package:adminluxeaura/controller/users_controller.dart';
import 'package:adminluxeaura/view/widget/users/managmentUserDialog/build_content_management_user_dialog.dart';
import 'package:adminluxeaura/view/widget/users/managmentUserDialog/build_header_management_user_dialog.dart';
import 'package:adminluxeaura/view/widget/users/managmentUserDialog/build_stats_cards_management_user_dialog.dart';
import 'package:adminluxeaura/view/widget/users/managmentUserDialog/build_tabs_management_user_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:adminluxeaura/data/model/users_model.dart';

class UsersManagementDialog extends StatefulWidget {
  final bool isDarkMode;
  final UsersModel initialUser;

  const UsersManagementDialog({
    super.key,
    required this.isDarkMode,
    required this.initialUser,
  });

  @override
  State<UsersManagementDialog> createState() => _UsersManagementDialogState();
}

class _UsersManagementDialogState extends State<UsersManagementDialog>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  late UsersManagementControllerImp controller;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);

    // تهيئة الـ Controller
    controller = Get.find<UsersManagementControllerImp>();

    // إذا كان هناك مستخدم محدد، قم بتحميل بياناته
    if (widget.initialUser != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _loadInitialUser();
      });
    }
  }

  void _loadInitialUser() {
    // تحويل بيانات العميل إلى UsersModel
    final user = UsersModel(
      usersId: widget.initialUser.usersId,
      usersName: widget.initialUser.usersName,
      usersEmail: widget.initialUser.usersEmail,
      usersPhone: widget.initialUser.usersPhone,
      usersApprove: widget.initialUser.usersApprove == 1 ? 1 : 0,
      isBlock: widget.initialUser.isBlock == 1 ? 1 : 0,
      usersCreate: widget.initialUser.usersCreate,
    );

    // تحرير المستخدم
    controller.editUser(user.usersId!);

    // الانتقال إلى تبويب التعديل
    tabController.animateTo(1);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UsersManagementControllerImp>(
      init: UsersManagementControllerImp(),
      builder: (controller) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.9,
            height: MediaQuery.of(context).size.height * 0.9,
            decoration: BoxDecoration(
              color: widget.isDarkMode ? const Color(0xFF0F0F14) : Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.4),
                  blurRadius: 40,
                  spreadRadius: 0,
                  offset: const Offset(0, 20),
                ),
              ],
            ),
            child: Column(
              children: [
                // Header
                BuildHeaderManagementUserDialog(
                  isDarkMode: widget.isDarkMode,
                  controllerSearch: controller.searchController,
                  onChangedSearch: controller.searchUsers,
                  currentFilter: controller.currentFilter,
                  onChangedFilterUsers: (value) {
                    controller.filterUsers(value!);
                  },
                ),

                // Stats Cards
                BuildStatsCardsManagementUserDialog(
                  controller: controller,
                  isDarkMode: widget.isDarkMode,
                ),

                // Tabs
                BuildTabsManagementUserDialog(
                  isDarkMode: widget.isDarkMode,
                  tabController: tabController,
                ),

                // Content
                BuildContentManagementUserDialog(
                  tabController: tabController,
                  controller: controller,
                  isDarkMode: widget.isDarkMode,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
