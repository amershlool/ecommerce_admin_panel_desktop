import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/addCouponDialog/build_discount_value.dart';
import 'package:adminluxeaura/view/widget/addCouponDialog/build_expiry_date.dart';
import 'package:adminluxeaura/view/widget/addCouponDialog/build_text_field_coupon.dart';
import 'package:flutter/material.dart';

class BuildCouponDetailsCard extends StatelessWidget {
  final bool isDarkMode;

  final TextEditingController nameController;
  final TextEditingController discountController;
  final TextEditingController countController;
  final TextEditingController expiryDateController;
  final void Function()? onTap;

  const BuildCouponDetailsCard({
    super.key,
    required this.isDarkMode,
    required this.nameController,
    required this.discountController,
    required this.countController,
    required this.expiryDateController,
    required this.onTap,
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
              'تفاصيل الكوبون',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: isDarkMode ? Colors.white : AppColor.black,
                letterSpacing: -0.5,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'قم بتعيين تفاصيل الكوبون الترويجي',
              style: TextStyle(
                fontSize: 13,
                color: isDarkMode
                    ? AppColor.grey.withValues(alpha: 0.8)
                    : AppColor.darkGray,
              ),
            ),
            SizedBox(height: 20),

            // Coupon Name
            BuildTextFieldCoupon(
              controller: nameController,
              label: 'اسم الكوبون',
              hint: 'مثال: SUMMER2024',
              prefixIcon: Icons.confirmation_number_rounded,
              isDarkMode: isDarkMode,
              onChanged: (onChanged) {},
              maxLength: 50,
              isRequired: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'يرجى إدخال اسم الكوبون';
                }
                if (value.length < 3) {
                  return 'الاسم يجب أن يكون 3 أحرف على الأقل';
                }
                return null;
              },
            ),

            SizedBox(height: 20),

            // Discount Value
            BuildDiscountValue(
              controller: discountController,
              label: 'قيمة الخصم',
              hint: '10',
              prefixIcon: Icons.repeat_rounded,
              isDarkMode: isDarkMode,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'يرجى إدخال قيمة الخصم';
                }
                final numValue = double.tryParse(value);
                if (numValue == null) {
                  return 'قيمة غير صالحة';
                }
                if (numValue < 1 || numValue > 100) {
                  return 'النسبة يجب أن تكون بين 1 و 100';
                }
                return null;
              },
            ),

            SizedBox(height: 20),

            // Usage Count and Expiry Date
            Row(
              children: [
                // Usage Count
                Expanded(
                  child: BuildDiscountValue(
                    controller: countController,
                    label: 'عدد مرات الاستخدام',
                    hint: '100',
                    prefixIcon: Icons.repeat_rounded,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'يرجى إدخال عدد المرات';
                      }
                      final intValue = int.tryParse(value);
                      if (intValue == null || intValue < 1) {
                        return 'يجب أن يكون العدد أكبر من صفر';
                      }
                      return null;
                    },
                    isDarkMode: isDarkMode,
                  ),
                ),

                SizedBox(width: 20),

                // Expiry Date
                Expanded(
                  child: BuildExpiryDate(
                    isDarkMode: isDarkMode,
                    onTap: onTap,
                    expiryDateController: expiryDateController,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
