import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/addCouponDialog/show_add_coupon_dialog.dart';
import 'package:flutter/material.dart';

class BuildButtonAddCoupon extends StatelessWidget {
  final bool isDarkMode;

  const BuildButtonAddCoupon({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {
          showDialog(context: context, builder: (context) {
            return AddCouponDialog(isDarkMode: isDarkMode);
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.primaryColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        icon: const Icon(Icons.add_rounded, size: 18),
        label: const Text(
          'إضافة كوبون جديد',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
