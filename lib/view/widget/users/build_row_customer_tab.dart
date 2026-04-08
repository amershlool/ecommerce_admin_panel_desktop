import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/users_model.dart';
import 'package:adminluxeaura/view/widget/users/build_status_badge_row_customer_tab.dart';
import 'package:flutter/material.dart';

class BuildRowCustomerTab extends StatelessWidget {
  final UsersModel customer;

  final bool isDarkMode;

  final String countOrders;

  final String totalSpent;

  String? lastOrder;

  final void Function()? onPressedShowCustomerDetails;
  final void Function()? onPressedShowSendEmailToCustomer;
  final void Function()? onPressedShowManagementUserDialog;

  BuildRowCustomerTab({
    super.key,
    required this.isDarkMode,
    required this.customer,
    required this.countOrders,
    required this.totalSpent,
    this.lastOrder,
    required this.onPressedShowCustomerDetails,
    required this.onPressedShowSendEmailToCustomer,
    required this.onPressedShowManagementUserDialog,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isDarkMode ? Colors.white12 : Colors.grey[200]!,
          ),
        ),
      ),
      child: Row(
        children: [
          // Customer Info
          Expanded(
            flex: 2,
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: _getStatusColor(
                    customer.isBlock.toString(),
                    customer.usersApprove.toString(),
                  ).withValues(alpha: 0.1),
                  child: Text(
                    _getInitials(customer.usersName!),
                    style: TextStyle(
                      color: _getStatusColor(
                        customer.isBlock.toString(),
                        customer.usersApprove.toString(),
                      ),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        customer.usersName!,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: isDarkMode ? Colors.white : Colors.black,
                        ),
                      ),
                      Text(
                        customer.usersEmail!,
                        style: TextStyle(
                          fontSize: 12,
                          color: isDarkMode ? Colors.white70 : Colors.grey[600],
                        ),
                      ),
                      Text(
                        customer.usersPhone!,
                        style: TextStyle(
                          fontSize: 11,
                          color: isDarkMode ? Colors.white60 : Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),



          // Status
          Expanded(
            flex: 1,
            child: BuildStatusBadgeRowCustomerTab(usersModel: customer),
          ),

          // Join Date
          Expanded(
            flex: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _formatDate(customer.usersCreate!),
                  style: TextStyle(
                    fontSize: 12,
                    color: isDarkMode ? Colors.white : Colors.black,
                  ),
                ),
                if (lastOrder != null)
                  Text(
                    'آخر طلب: ${_formatDate(lastOrder!)}',
                    style: TextStyle(
                      fontSize: 11,
                      color: isDarkMode ? Colors.white60 : Colors.grey[500],
                    ),
                  ),
              ],
            ),
          ),

          // Actions
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // View Details
                IconButton(
                  onPressed: onPressedShowCustomerDetails,
                  icon: Icon(
                    Icons.remove_red_eye_outlined,
                    color: AppColor.primaryColor,
                    size: 18,
                  ),
                  tooltip: 'عرض التفاصيل',
                ),

                // Send Email
                IconButton(
                  onPressed: onPressedShowSendEmailToCustomer,
                  icon: Icon(
                    Icons.email_outlined,
                    color: AppColor.accentColor,
                    size: 18,
                  ),
                  tooltip: 'إرسال بريد',
                ),

                // User Management (Admin Only)
                IconButton(
                  onPressed: onPressedShowManagementUserDialog,
                  icon: Icon(
                    Icons.admin_panel_settings,
                    color: AppColor.secondaryColor,
                    size: 18,
                  ),
                  tooltip: 'إدارة المستخدم',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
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

String _getInitials(String name) {
  name = name.trim();
  if (name.isEmpty) return "";
  if (name.length == 1) {
    return name.toUpperCase();
  }
  return name.substring(0, 2).toUpperCase();
}
