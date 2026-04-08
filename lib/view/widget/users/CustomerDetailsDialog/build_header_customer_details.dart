import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/users_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildHeaderCustomerDetails extends StatelessWidget {
  final bool isDarkMode ;
  final UsersModel customer;

  const BuildHeaderCustomerDetails({super.key, required this.isDarkMode, required this.customer});

  @override
  Widget build(BuildContext context) {
   return Container(
      padding: const EdgeInsets.only(top: 24,bottom: 10,right: 24,left: 25),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF16161D) : AppColor.background2,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: _getStatusColor(customer.isBlock!.toString(),customer.usersApprove!.toString()).withValues(alpha: 0.1),
                child: Text(
                  _getInitials(customer.usersName!),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: _getStatusColor(customer.isBlock!.toString(),customer.usersApprove!.toString()),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    customer.usersName!,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                  Text(
                    customer.usersEmail!,
                    style: TextStyle(
                      fontSize: 14,
                      color: isDarkMode ? Colors.white70 : Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
          IconButton(
            onPressed: () => Get.back(),
            icon: Icon(
              Icons.close,
              color: isDarkMode ? Colors.white70 : Colors.grey[600],
            ),
          ),
        ],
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
  String _getInitials(String name) {
    name = name.trim();
    if (name.isEmpty) return "";
    if (name.length == 1) {
      return name.toUpperCase();
    }
    return name.substring(0, 2).toUpperCase();
  }

}
