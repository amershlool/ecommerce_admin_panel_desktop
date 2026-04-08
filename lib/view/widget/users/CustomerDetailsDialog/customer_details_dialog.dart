import 'package:adminluxeaura/controller/users_controller.dart';
import 'package:adminluxeaura/data/model/orders_user_model.dart';
import 'package:adminluxeaura/data/model/users_model.dart';
import 'package:adminluxeaura/view/widget/users/CustomerDetailsDialog/build_header_customer_details.dart';
import 'package:adminluxeaura/view/widget/users/CustomerDetailsDialog/build_info_row_customer_details.dart';
import 'package:adminluxeaura/view/widget/users/CustomerDetailsDialog/build_stat_detail_card_customer_details.dart';
import 'package:adminluxeaura/view/widget/admin_password_dialog.dart';
import 'package:adminluxeaura/view/widget/users/send_email_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:adminluxeaura/core/constant/color.dart';

class CustomerDetailsDialog extends StatelessWidget {
  final UsersModel customer;
  final bool isDarkMode;

  const CustomerDetailsDialog({
    super.key,
    required this.customer,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    final UsersManagementControllerImp usersManagementControllerImp = Get
        .find();
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: Container(
        width: 600,
        decoration: BoxDecoration(
          color: isDarkMode ? const Color(0xFF0F0F14) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 30,
              spreadRadius: 0,
              offset: const Offset(0, 20),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            BuildHeaderCustomerDetails(
              isDarkMode: isDarkMode,
              customer: customer,
            ),

            // Body
            Padding(
              padding: const EdgeInsets.only(
                top: 10,
                bottom: 24,
                right: 24,
                left: 24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Stats Row
                  Row(
                    children: [
                      BuildStatDetailCardCustomerDetails(
                        title: 'عدد الطلبات',
                        value: usersManagementControllerImp.ordersUser.length
                            .toString(),
                        icon: Icons.shopping_bag_outlined,
                        isDarkMode: isDarkMode,
                      ),
                      const SizedBox(width: 16),
                      BuildStatDetailCardCustomerDetails(
                        title: 'إجمالي المشتريات',
                        value: OrderStatisticsHelper.getTotalSpent(
                          usersManagementControllerImp.ordersUser,
                        ).toStringAsFixed(2),
                        icon: Icons.attach_money_outlined,
                        isDarkMode: isDarkMode,
                      ),
                      const SizedBox(width: 16),
                      BuildStatDetailCardCustomerDetails(
                        title: 'تاريخ التسجيل',
                        value: _formatDate(customer.usersCreate!),
                        icon: Icons.calendar_today_outlined,
                        isDarkMode: isDarkMode,
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Customer Information
                  Text(
                    'معلومات العميل',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isDarkMode ? Colors.white10 : Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        BuildInfoRowCustomerDetails(
                          label: 'رقم الهاتف',
                          value: customer.usersPhone!,
                          isDarkMode: isDarkMode,
                        ),
                        const SizedBox(height: 12),
                        BuildInfoRowCustomerDetails(
                          label: 'آخر طلب',
                          value:
                          OrderStatisticsHelper.getLastOrderDate(
                            usersManagementControllerImp.ordersUser,
                          ) !=
                              null
                              ? _formatDate(
                            OrderStatisticsHelper.getLastOrderDate(
                              usersManagementControllerImp.ordersUser,
                            ).toString(),
                          )
                              : 'لا يوجد طلبات',
                          isDarkMode: isDarkMode,
                        ),
                        const SizedBox(height: 12),
                        BuildInfoRowCustomerDetails(
                          label: 'حالة الحساب',
                          value: _getStatusText(
                            customer.isBlock!,
                            customer.usersApprove!,
                          ),
                          valueColor: _getStatusColor(
                            customer.isBlock!.toString(),
                            customer.usersApprove!.toString(),
                          ),
                          isDarkMode: isDarkMode,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Recent Orders
                  Text(
                    'جميع الطلبات لهذا المستخدم',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),

                  Container(
                    height: 150,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isDarkMode ? Colors.white10 : Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isDarkMode ? Colors.white24 : Colors.grey[300]!,
                      ),
                    ),
                    child: usersManagementControllerImp.ordersUser.isNotEmpty
                        ? ListView.builder(
                      itemCount:
                      usersManagementControllerImp.ordersUser.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor: AppColor.primaryColor
                                .withValues(alpha: 0.1),
                            child: Icon(
                              Icons.shopping_bag,
                              color: AppColor.primaryColor,
                              size: 16,
                            ),
                          ),
                          title: Text(
                            'طلب #${usersManagementControllerImp
                                .ordersUser[index].ordersId}',
                            style: TextStyle(
                              fontSize: 14,
                              color: isDarkMode
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                          subtitle: Text(
                            'JD ${usersManagementControllerImp.ordersUser[index]
                                .totalPrice}\n'
                                "التاريخ : ${usersManagementControllerImp
                                .ordersUser[index].orderDatetime}",
                            style: TextStyle(
                              fontSize: 12,
                              color: isDarkMode
                                  ? Colors.white70
                                  : Colors.grey[600],
                            ),
                          ),
                        );
                      },
                    )
                        : Center(
                      child: Text(
                        'لا توجد طلبات بعد',
                        style: TextStyle(
                          color: isDarkMode
                              ? Colors.white70
                              : Colors.grey[600],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Actions
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(
                        onPressed: () => Get.back(),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: isDarkMode
                              ? Colors.white70
                              : Colors.grey[700],
                          side: BorderSide(
                            color: isDarkMode
                                ? Colors.white24
                                : Colors.grey[300]!,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 12,
                          ),
                        ),
                        child: const Text('إغلاق'),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: () {
                          Get.dialog(
                            AdminPasswordDialog(
                                onSuccess: () {
                                  Get.dialog(SendEmailDialog(customer: customer,
                                      isDarkMode: isDarkMode)
                                  );
                                }, isDarkMode: isDarkMode),
                            barrierColor: Colors.black54,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 12,
                          ),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.message_outlined, size: 18),
                            SizedBox(width: 8),
                            Text('إرسال رسالة'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String isBlock, String usersApprove) {
    if (isBlock == '1') {
      return AppColor.dangerColor;
    }
    if (usersApprove == '1') {
      return AppColor.secondaryColor;
    } else {
      return Colors.orange;
    }
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dateString;
    }
  }

  String _getStatusText(int isBlock, int usersApprove) {
    if (isBlock == 1) {
      return 'محظور';
    }

    if (usersApprove == 1) {
      return 'نشط';
    }

    return 'غير نشط';
  }
}
