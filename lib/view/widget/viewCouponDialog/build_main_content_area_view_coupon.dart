import 'package:adminluxeaura/controller/coupon_controller.dart';
import 'package:adminluxeaura/core/function/coupon/calculateDaysRemaining.dart';
import 'package:adminluxeaura/data/model/coupon_model.dart';
import 'package:adminluxeaura/view/widget/dialog/confirmation_dialog.dart';
import 'package:adminluxeaura/view/widget/viewCouponDialog/build_footer_view_coupon.dart';
import 'package:adminluxeaura/view/widget/viewCouponDialog/build_header_content_area_view_coupon.dart';
import 'package:adminluxeaura/view/widget/viewCouponDialog/build_view_coupon_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildMainContentAreaViewCoupon extends StatelessWidget {
  final bool isDarkMode;
  final String valueTypeDropdownButton;
  final String valueSortByDropdownButton;
  final void Function(String?)? onChangedValueType;
  final void Function(String?)? onChangedValueSortBy;
  final List<CouponModel> coupons;
  final void Function()? onPressedEdite;

  const BuildMainContentAreaViewCoupon({
    super.key,
    required this.isDarkMode,
    required this.valueTypeDropdownButton,
    required this.valueSortByDropdownButton,
    required this.onChangedValueType,
    required this.onChangedValueSortBy,
    required this.coupons,
    required this.onPressedEdite,
  });

  @override
  Widget build(BuildContext context) {
    final CouponControllerImp couponControllerImp = Get.find();
    final List<CouponModel> filteredCoupons = couponControllerImp
        .getFilteredCoupons();

    return Expanded(
      child: Column(
        children: [
          // Header
          BuildHeaderContentAreaViewCoupon(
            isDarkMode: isDarkMode,
            valueTypeDropdownButton: valueTypeDropdownButton,
            valueSortByDropdownButton: valueSortByDropdownButton,
            onChangedValueType: onChangedValueType,
            onChangedValueSortBy: onChangedValueSortBy,
          ),
          // Coupons List
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(10),
              child: Wrap(
                spacing: 5,
                runSpacing: 16,
                children: filteredCoupons.map((coupon) {
                  return BuildViewCouponCard(
                    daysRemaining: calculateDaysRemaining(
                      coupon.couponExpireDate,
                    ).toString(),
                    usagePercentage: coupon.usagePercentage.toStringAsFixed(2),
                    isExpired: coupon.isExpired,
                    isExpiringSoon: coupon.isExpiringSoon,
                    remainingCount: coupon.remainingCount.toString(),
                    isDarkMode: isDarkMode,
                    discount: coupon.couponDiscount.toString(),
                    nameCoupon: coupon.couponName,
                    onPressedEdite: () {
                      ConfirmationDialog.showSuccessDialog(
                        context: context,
                        title: "dfgdfg",
                        message: "fidfjoghdfuighdfuigh",
                        onConfirm: () {},
                        isDarkMode: isDarkMode,
                      );
                    },
                    usedCount: coupon.couponUsedCount.toString(),
                    totalCountOneCoupon: coupon.couponCount.toString(),
                    onPressedDelete: () {
                      ConfirmationDialog.showDeleteDialog(
                        context: context,
                        itemName: coupon.couponName,
                        onDelete: () {
                          couponControllerImp.deleteCoupon(
                            coupon.couponId.toString(),
                            context,
                            isDarkMode,
                          );
                        },
                        isDarkMode: isDarkMode,
                      );
                    },
                    expireDate: coupon.couponExpireDate,
                  );
                }).toList(),
              ),
            ),
          ),

          // Footer
          BuildFooterViewCoupon(
            isDarkMode: isDarkMode,
            totalAllCoupons: couponControllerImp.data.length.toString(),
            filteredCoupons: couponControllerImp
                .getFilteredCoupons()
                .length
                .toString(),
          ),
        ],
      ),
    );
  }
}
