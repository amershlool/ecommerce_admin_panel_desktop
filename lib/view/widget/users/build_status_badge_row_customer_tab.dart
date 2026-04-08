import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/users_model.dart';
import 'package:flutter/material.dart';

class BuildStatusBadgeRowCustomerTab extends StatelessWidget {
  final UsersModel usersModel;

  const BuildStatusBadgeRowCustomerTab({super.key, required this.usersModel});

  @override
  Widget build(BuildContext context) {
    Map<String, dynamic> getUserStatusConfig({
      required int isBlock,
      required int usersApprove,
    }) {
      // أولوية البلوك
      if (isBlock == 1) {
        return {'label': 'محظور', 'color': AppColor.dangerColor};
      }

      // إذا لم يكن محظور
      if (usersApprove == 1) {
        return {'label': 'نشط', 'color': AppColor.secondaryColor};
      }

      return {'label': 'غير نشط', 'color': Colors.orange};
    }

    final config = getUserStatusConfig(
      isBlock: usersModel.isBlock!,
      usersApprove: usersModel.usersApprove!,
    );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: config['color'].withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: config['color'].withOpacity(0.3)),
      ),
      child: Text(
        config['label'],
        style: TextStyle(
          fontSize: 10,
          color: config['color'],
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
