import 'package:adminluxeaura/controller/users_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/users/managmentUserDialog/build_form_field_management_user_dialog.dart';
import 'package:adminluxeaura/view/widget/users/managmentUserDialog/build_info_row_management_user_dialog.dart';
import 'package:flutter/material.dart';

class BuildAddEditUserTabManagementUserDialog extends StatelessWidget {
  final UsersManagementControllerImp controller ;
  final bool isDarkMode ;
  final TabController tabController ;
  const BuildAddEditUserTabManagementUserDialog({super.key, required this.controller, required this.isDarkMode, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Form Title
            Text(
              controller.currentEditingUser?.usersId == 0
                  ? 'إضافة مستخدم جديد'
                  : 'تعديل بيانات المستخدم',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              controller.currentEditingUser?.usersId == 0
                  ? 'قم بإدخال بيانات المستخدم الجديد'
                  : 'تعديل بيانات المستخدم ${controller.currentEditingUser
                  ?.usersName}',
              style: TextStyle(
                fontSize: 14,
                color: isDarkMode ? Colors.white70 : Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),

            // Form Fields
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Column
                Expanded(
                  child: Column(
                    children: [
                      BuildFormFieldManagementUserDialog(
                        label: 'اسم المستخدم',
                        controller: controller.nameController,
                        icon: Icons.person_outline, isDarkMode: isDarkMode,
                      ),
                      const SizedBox(height: 16),
                      BuildFormFieldManagementUserDialog(
                        label: 'البريد الإلكتروني',
                        controller: controller.emailController,
                        icon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress, isDarkMode: isDarkMode,
                      ),
                      const SizedBox(height: 16),
                      BuildFormFieldManagementUserDialog(
                        label: 'رقم الهاتف',
                        controller: controller.phoneController,
                        icon: Icons.phone_outlined,
                        keyboardType: TextInputType.phone, isDarkMode: isDarkMode,
                      ),
                      const SizedBox(height: 16),
                      BuildFormFieldManagementUserDialog(
                        label: 'كلمة المرور',
                        controller: controller.passwordController,
                        icon: Icons.lock_outline,
                        obscureText: true,
                        hintText: controller.currentEditingUser?.usersId == 0
                            ? 'أدخل كلمة المرور'
                            : 'اتركه فارغاً للحفاظ على كلمة المرور الحالية', isDarkMode: isDarkMode,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 32),

                // Right Column
                Expanded(
                  child: Column(
                    children: [
                      // Status Switches
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isDarkMode ? Colors.white10 : Colors
                              .grey[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isDarkMode ? Colors.white24 : Colors
                                .grey[200]!,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'حالة الحساب',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isDarkMode ? Colors.white : Colors
                                    .black,
                              ),
                            ),
                            const SizedBox(height: 12),

                            // Approved Switch
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'الحساب مفعل',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isDarkMode
                                        ? Colors.white70
                                        : Colors.grey[700],
                                  ),
                                ),
                                Switch(
                                  value: controller.isUserApproved,
                                  onChanged: (value) {
                                    controller.isUserApproved = value;
                                    controller.update();
                                  },
                                  activeColor: AppColor.secondaryColor,
                                ),
                              ],
                            ),

                            // Blocked Switch
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'حظر الحساب',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isDarkMode
                                        ? Colors.white70
                                        : Colors.grey[700],
                                  ),
                                ),
                                Switch(
                                  value: controller.isUserBlocked,
                                  onChanged: (value) {
                                    controller.isUserBlocked = value;
                                    controller.update();
                                  },
                                  activeColor: AppColor.dangerColor,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Additional Info
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isDarkMode ? Colors.white10 : Colors
                              .grey[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isDarkMode ? Colors.white24 : Colors
                                .grey[200]!,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'معلومات إضافية',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isDarkMode ? Colors.white : Colors
                                    .black,
                              ),
                            ),
                            const SizedBox(height: 12),

                            if (controller.currentEditingUser?.usersId != 0)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  BuildInfoRowManagementUserDialog(
                                    icon: Icons.calendar_today,
                                    label: 'تاريخ التسجيل',
                                    value: controller.formatDate(
                                        controller.currentEditingUser
                                            ?.usersCreate ?? ''), isDarkMode: isDarkMode,
                                  ),
                                  const SizedBox(height: 8),
                                  BuildInfoRowManagementUserDialog(
                                    icon: Icons.person,
                                    label: 'معرف المستخدم',
                                    value: controller.currentEditingUser
                                        ?.usersId.toString() ?? '', isDarkMode: isDarkMode,
                                  ),
                                ],
                              )
                            else
                              Text(
                                'سيتم إنشاء حساب جديد',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: isDarkMode
                                      ? Colors.white70
                                      : Colors.grey[600],
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Cancel Button
                OutlinedButton(
                  onPressed: () {
                    controller.toggleEditMode();
                    tabController.animateTo(0);
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: isDarkMode ? Colors.white70 : Colors
                        .grey[700],
                    side: BorderSide(
                      color: isDarkMode ? Colors.white24 : Colors
                          .grey[300]!,
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('إلغاء'),
                ),
                const SizedBox(width: 12),

                // Save Button
                ElevatedButton(
                  onPressed: controller.saveChanges,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                    shadowColor: Colors.transparent,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.save, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        controller.currentEditingUser?.usersId == 0
                            ? 'إضافة المستخدم'
                            : 'حفظ التغييرات',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),

                // Add New Button (if editing)
                if (controller.currentEditingUser?.usersId != 0) ...[
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: () {
                      controller.addNewUser();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.secondaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                      shadowColor: Colors.transparent,
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.add, size: 18),
                        SizedBox(width: 8),
                        Text('إضافة جديد'),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
