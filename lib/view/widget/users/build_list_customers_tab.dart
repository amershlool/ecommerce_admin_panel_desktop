import 'package:adminluxeaura/controller/users_controller.dart';
import 'package:adminluxeaura/data/model/users_model.dart';
import 'package:adminluxeaura/view/widget/users/CustomerDetailsDialog/customer_details_dialog.dart';
import 'package:adminluxeaura/view/widget/admin_password_dialog.dart';
import 'package:adminluxeaura/view/widget/users/build_header_table_list_customer_tab.dart';
import 'package:adminluxeaura/view/widget/users/build_row_customer_tab.dart';
import 'package:adminluxeaura/view/widget/users/send_email_dialog.dart';
import 'package:adminluxeaura/view/widget/users/managmentUserDialog/users_management_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildListCustomersTab extends StatelessWidget {
  final bool isDarkMode;

  final List<UsersModel> filteredCustomers;

  final String countOrders;

  final String totalSpent;

  const BuildListCustomersTab({
    super.key,
    required this.isDarkMode,
    required this.filteredCustomers,
    required this.countOrders,
    required this.totalSpent,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: isDarkMode ? Colors.white10 : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDarkMode ? Colors.white24 : Colors.grey[200]!,
          ),
        ),
        child: Column(
          children: [
            // Table Header
            BuildHeaderTableListCustomerTab(isDarkMode: isDarkMode),
            // Customers List
            Expanded(
              child: ListView.builder(
                itemCount: filteredCustomers.length,
                itemBuilder: (context, index) {
                  final UsersModel customer = filteredCustomers[index];
                  return BuildRowCustomerTab(
                    isDarkMode: isDarkMode,
                    customer: customer,
                    countOrders: countOrders,
                    totalSpent: totalSpent,
                    onPressedShowCustomerDetails: () async {
                      Get.dialog(
                        AdminPasswordDialog(
                          onSuccess: () async {
                            UsersManagementControllerImp
                            usersManagementControllerImp = Get.find();
                            await usersManagementControllerImp
                                .getOrdersUserData(customer.usersId.toString());
                            showCustomerDetails(customer);
                          },
                          isDarkMode: isDarkMode,
                        ),
                        barrierColor: Colors.black54,
                      );
                    },
                    onPressedShowSendEmailToCustomer: () {
                      Get.dialog(
                        AdminPasswordDialog(
                          onSuccess: () async {
                            Get.dialog(
                              SendEmailDialog(
                                customer: customer,
                                isDarkMode: isDarkMode,
                              ),
                              barrierColor: Colors.black54,
                            );
                          },
                          isDarkMode: isDarkMode,
                        ),
                        barrierColor: Colors.black54,
                      );
                    },
                    onPressedShowManagementUserDialog: () {
                      Get.dialog(
                        AdminPasswordDialog(
                          onSuccess: () async {
                            Get.dialog(
                              UsersManagementDialog(
                                isDarkMode: isDarkMode,
                                initialUser: customer,
                              ),
                            );
                          },
                          isDarkMode: isDarkMode,
                        ),
                        barrierColor: Colors.black54,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showCustomerDetails(UsersModel customer) {
    Get.dialog(
      CustomerDetailsDialog(customer: customer, isDarkMode: isDarkMode),
      barrierColor: Colors.black54,
    );
  }
}
