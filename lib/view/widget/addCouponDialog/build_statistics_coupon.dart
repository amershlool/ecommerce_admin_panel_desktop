import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/addCouponDialog/build_stat_card_coupon.dart';
import 'package:flutter/material.dart';

class BuildStatisticsCoupon extends StatelessWidget {
  final bool isDarkMode;

  final TextEditingController discountController;
  final TextEditingController countController;
  final   DateTime? selectedExpiryDate;

  const BuildStatisticsCoupon({
    super.key,
    required this.isDarkMode,
    required this.discountController, required this.countController,required this.selectedExpiryDate,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: isDarkMode ? Color(0xFF2D2D44) : AppColor.background2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isDarkMode ? Colors.grey[700]! : Colors.grey[200]!,
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'إحصائيات الكوبون',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: isDarkMode ? Colors.white : AppColor.black,
                letterSpacing: -0.5,
              ),
            ),
            SizedBox(height: 16),

            Row(
              children: [
                BuildStatCardCoupon(
                  title: 'إجمالي الخصم',
                  value: discountController.text,
                  icon: Icons.discount_rounded,
                  color: AppColor.primaryColor,
                  isDarkMode: isDarkMode,
                ),

                SizedBox(width: 16),
                BuildStatCardCoupon(
                  title: 'المستخدمين المحتملين',
                  value: countController.text,
                  icon: Icons.people_alt_rounded,
                  color: AppColor.secondaryColor,
                  isDarkMode: isDarkMode,
                ),
                SizedBox(width: 16),
                BuildStatCardCoupon(
                  title: 'الأيام المتبقية',
                  value: selectedExpiryDate != null
                      ? selectedExpiryDate!
                      .difference(DateTime.now())
                      .inDays
                      .toString()
                      : '30',
                  icon: Icons.timer_rounded,
                  color: AppColor.accentColor,
                  isDarkMode: isDarkMode,
                ),

              ],
            ),
          ],
        ),
      ),
    );
  }
}
