import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/users_model.dart';
import 'package:flutter/material.dart';

class BuildStatusBadgeManagementUserDialog extends StatelessWidget {
  final UsersModel user ;
  const BuildStatusBadgeManagementUserDialog({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    if (user.isBlock == 1) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: AppColor.dangerColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          'محظور',
          style: TextStyle(
            fontSize: 10,
            color: AppColor.dangerColor,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    if (user.usersApprove == 1) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: AppColor.secondaryColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          'نشط',
          style: TextStyle(
            fontSize: 10,
            color: AppColor.secondaryColor,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppColor.accentColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        'في انتظار التفعيل',
        style: TextStyle(
          fontSize: 10,
          color: AppColor.accentColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
