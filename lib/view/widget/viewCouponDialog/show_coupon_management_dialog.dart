import 'package:adminluxeaura/controller/coupon_controller.dart';
import 'package:adminluxeaura/core/function/coupon/calculateAverageDiscount.dart';
import 'package:adminluxeaura/core/function/coupon/calculateAverageUsage.dart';
import 'package:adminluxeaura/core/function/coupon/countActiveCoupons.dart';
import 'package:adminluxeaura/core/function/coupon/countExpiredCoupons.dart';
import 'package:adminluxeaura/core/function/coupon/countExpiringSoonCoupons.dart';
import 'package:adminluxeaura/core/function/coupon/getTotalCouponUsages.dart';
import 'package:adminluxeaura/view/widget/dialog/confirmation_dialog.dart';
import 'package:adminluxeaura/view/widget/viewCouponDialog/build_left_sidebar_statistics.dart';
import 'package:adminluxeaura/view/widget/viewCouponDialog/build_main_content_area_view_coupon.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:adminluxeaura/core/constant/color.dart';

class ShowCouponManagementDialog extends StatelessWidget {
  final bool isDarkMode;

  const ShowCouponManagementDialog({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return GetBuilder<CouponControllerImp>(
      builder: (couponController) {
        return Dialog(
          insetPadding: const EdgeInsets.all(20),
          backgroundColor: Colors.transparent,
          child: Container(
            width: screenWidth * 0.8,
            height: 750,
            constraints: const BoxConstraints(
              maxWidth: 1100,
              maxHeight: 750,
            ),
            decoration: BoxDecoration(
              color: isDarkMode ? const Color(0xFF121212) : AppColor.background,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 30,
                  spreadRadius: 0,
                  offset: const Offset(0, 10),
                ),
              ],
              border: Border.all(
                color: isDarkMode
                    ? AppColor.primaryColor.withOpacity(0.2)
                    : AppColor.coldOrange.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                // Left Sidebar - Statistics
                BuildLeftSidebarStatistics(
                  isDarkMode: isDarkMode,
                  totalCoupons: couponController.data.length.toString(),
                  totalActiveCoupons: countActiveCoupons(couponController.data).toString(),
                  totalUses: getTotalCouponUsages(couponController.data).toString(),
                  totalExpiredCoupons: countExpiredCoupons(couponController.data).toString(),
                  averageDiscount: "${calculateAverageDiscount(couponController.data).toStringAsFixed(2)}%",
                  averageUsage: "${calculateAverageUsage(couponController.data)}%",
                  daysRemaining: countExpiringSoonCoupons(couponController.data).toString(),
                ),
                // Main Content Area
                BuildMainContentAreaViewCoupon(
                  isDarkMode: isDarkMode,
                  valueTypeDropdownButton: couponController.filterType,
                  valueSortByDropdownButton: couponController.sortBy,
                  onChangedValueType: (value) {
                    couponController.updateFilter(value!);
                  },
                  onChangedValueSortBy: (value) {
                    couponController.updateSort(value!);
                  },
                  coupons: couponController.getFilteredCoupons(),
                  onPressedEdite: () {},
                )
              ],
            ),
          ),
        );
      },
    );
  }
}