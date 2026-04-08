import 'package:adminluxeaura/controller/coupon_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/addCouponDialog/build_action_buttons_coupon.dart';
import 'package:adminluxeaura/view/widget/addCouponDialog/build_coupon_details_card.dart';
import 'package:adminluxeaura/view/widget/addCouponDialog/build_coupon_preview.dart';
import 'package:adminluxeaura/view/widget/addCouponDialog/build_header_add_coupon.dart';
import 'package:adminluxeaura/view/widget/addCouponDialog/build_statistics_coupon.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddCouponDialog extends GetView<CouponControllerImp> {
  final bool isDarkMode;

  const AddCouponDialog({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.all(20),
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: ScaleTransition(
        scale: controller.scaleAnimation,
        child: FadeTransition(
          opacity: controller.fadeAnimation,
          child: Container(
            constraints: BoxConstraints(
              maxWidth: 600,
              maxHeight: MediaQuery.of(context).size.height * 0.8,
            ),
            decoration: BoxDecoration(
              color: isDarkMode ? Color(0xFF1E1E2E) : AppColor.background,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppColor.black.withValues(alpha: 0.25),
                  blurRadius: 40,
                  spreadRadius: -5,
                  offset: Offset(0, 20),
                ),
              ],
              border: Border.all(
                color: isDarkMode
                    ? AppColor.primaryColor.withValues(alpha: 0.2)
                    : AppColor.coldOrange.withValues(alpha: 0.5),
                width: 1,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                BuildHeaderAddCoupon(isDarkMode: isDarkMode),

                Expanded(
                  child: SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(28),
                    child: Form(
                      key: controller.formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GetBuilder<CouponControllerImp>(
                            builder: (controller) {
                              return BuildCouponPreview(
                                nameController: controller.nameController,
                                discountController:
                                    controller.discountController,
                                countController: controller.countController,
                                selectedExpiryDate:
                                    controller.selectedExpiryDate,
                              );
                            },
                          ),
                          SizedBox(height: 32),
                          GetBuilder<CouponControllerImp>(
                            builder: (controller) {
                              return BuildCouponDetailsCard(
                                isDarkMode: isDarkMode,
                                nameController: controller.nameController,
                                discountController:
                                    controller.discountController,
                                countController: controller.countController,
                                expiryDateController:
                                    controller.expiryDateController,
                                onTap: () {
                                  controller.selectExpiryDateFu(
                                    context,
                                    isDarkMode,
                                  );
                                },
                              );
                            },
                          ),
                          GetBuilder<CouponControllerImp>(
                            builder: (controller) {
                              return BuildStatisticsCoupon(
                                isDarkMode: isDarkMode,
                                discountController:
                                    controller.discountController,
                                countController: controller.countController,
                                selectedExpiryDate:
                                    controller.selectedExpiryDate,
                              );
                            },
                          ),

                          SizedBox(height: 32),
                          GetBuilder<CouponControllerImp>(
                            builder: (controller) {
                              return BuildActionButtonsCoupon(
                                isLoading: controller.isLoading,
                                onPressedSave: () {
                                  controller.addCoupon(
                                    controller.nameController.text,
                                    controller.countController.text,
                                    controller.discountController.text,
                                    controller.expiryDateController.text,
                                    context,
                                    isDarkMode,
                                  );
                                },
                                isDarkMode: isDarkMode,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
