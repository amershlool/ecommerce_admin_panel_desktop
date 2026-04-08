import 'package:adminluxeaura/controller/orders_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/orders_details_model.dart';
import 'package:adminluxeaura/data/model/orders_model.dart';
import 'package:adminluxeaura/view/widget/order/details/build_content_tab_bar_view_order_details.dart';
import 'package:adminluxeaura/view/widget/order/details/build_footer_order_details.dart';
import 'package:adminluxeaura/view/widget/order/details/build_header_orders_details.dart';
import 'package:adminluxeaura/view/widget/order/details/build_tab_bar_order_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderDetailsDialog extends StatefulWidget {
  final OrdersModel order;
  final List<OrdersDetailsModel> orderDetails;
  final bool isDarkMode;

  const OrderDetailsDialog({
    super.key,
    required this.order,
    required this.orderDetails,
    required this.isDarkMode,
  });

  @override
  State<OrderDetailsDialog> createState() => _OrderDetailsDialogState();
}

class _OrderDetailsDialogState extends State<OrderDetailsDialog>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final OrdersController controller = Get.find<OrdersController>();
  final ScrollController _mainScrollController = ScrollController();

  // إحصائيات الطلب
  double get totalItems => widget.orderDetails.length.toDouble();

  int get totalProductsCount =>
      widget.orderDetails.fold(0, (sum, item) => sum + (item.countItems ?? 1));

  double get orderSubtotal =>
      widget.orderDetails.fold(
        0.0,
            (sum, item) => sum + item.totalOriginalPrice,
      );

  double get orderDiscount =>
      widget.orderDetails.fold(
        0.0,
            (sum, item) => sum + item.totalDiscountAmount,
      );

  double get orderTotal =>
      widget.orderDetails.fold(0.0, (sum, item) => sum + item.totalItemPrice);

  double get orderSavings => orderDiscount;

  double get deliveryPrice =>
      widget.order.ordersPricedelivrey?.toDouble() ?? 0.0;

  double get taxAmount => widget.order.taxAmount?.toDouble() ?? 0.0;



  @override
  void initState() {
    super.initState();
    _tabController = TabController(length:2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _mainScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: widget.isDarkMode ? Colors.grey[900] : Colors.white,
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery
              .of(context)
              .size
              .height * 0.95,
          maxWidth: MediaQuery
              .of(context)
              .size
              .width * 0.55,
        ),
        child: Scrollbar(
          controller: _mainScrollController,
          child: SingleChildScrollView(
            controller: _mainScrollController,
            physics: const BouncingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header مع معلومات الطلب
                BuildHeaderOrdersDetails(
                  order: widget.order,
                  isDarkMode: widget.isDarkMode,
                  orderDiscount: orderDiscount,
                  orderSubtotal: orderSubtotal,
                  totalProductsCount: totalProductsCount,
                  totalItems: totalItems,
                  orderTotal: orderTotal,
                  orderSavings: orderSavings,
                ),

                // Tab Bar
                BuildTabBarOrderDetails(isDarkMode: widget.isDarkMode,
                    tabController: _tabController),

                // محتوى التبويبات
                BuildContentTabBarViewOrderDetails(
                    tabController: _tabController,
                    isDarkMode: widget.isDarkMode,
                    orderDetails: widget.orderDetails,
                    orderTotal: orderTotal,
                    totalProductsCount: totalProductsCount,
                    orderSavings: orderSavings,
                    orderSubtotal: orderSubtotal,
                    orderDiscount: orderDiscount,
                    deliveryPrice: deliveryPrice,
                    taxAmount: taxAmount,
                    order: widget.order),
                // Footer مع الإجمالي
                BuildFooterOrderDetails(isDarkMode: widget.isDarkMode, orderTotal: orderTotal, orderSavings: orderSavings),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
