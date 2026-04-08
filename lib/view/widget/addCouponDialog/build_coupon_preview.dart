import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/addCouponDialog/build_preview_detail.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BuildCouponPreview extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController discountController;
  final TextEditingController countController;
  final DateTime? selectedExpiryDate;


  const BuildCouponPreview({
    super.key,
    required this.nameController,
    required this.discountController,
    required this.countController,
    required this.selectedExpiryDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColor.couponGradient,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withValues(alpha: 0.3),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'كوبون خصم',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.9),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    nameController.text.isNotEmpty
                        ? nameController.text.toUpperCase()
                        : 'SUMMER2024',
                    style: TextStyle(
                      fontSize: 28,
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                      fontFamily: 'Courier',
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      'خصم',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: 0.8),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      "${discountController.text} %",
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Divider(color: Colors.white.withValues(alpha: 0.3), height: 1),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BuildPreviewDetail(
                icon: Icons.repeat_rounded,
                title: 'عدد الاستخدامات',
                value: countController.text,
              ),
              BuildPreviewDetail(
                icon: Icons.calendar_today_rounded,
                title: 'ينتهي في',
                value: selectedExpiryDate != null
                    ? DateFormat('dd/MM/yyyy').format(selectedExpiryDate!)
                    : '30 يوم',
              ),
              BuildPreviewDetail(
                icon: Icons.verified_rounded,
                title: 'النوع',
                value: "نسبة مئوية",
              ),
            ],
          ),
        ],
      ),
    );
  }
}
