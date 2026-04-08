import 'package:adminluxeaura/data/model/orders_details_model.dart';
import 'package:adminluxeaura/data/model/orders_model.dart';
import 'package:adminluxeaura/view/widget/order/details/build_products_tab_order_details.dart';
import 'package:adminluxeaura/view/widget/order/details/build_summary_tab_order_details.dart';
import 'package:flutter/material.dart';

class BuildContentTabBarViewOrderDetails extends StatelessWidget {
  final TabController tabController;
  final bool isDarkMode;
  final List<OrdersDetailsModel> orderDetails;
  final double orderTotal;
  final int totalProductsCount;
  final double orderSavings;
  final double orderSubtotal ;
  final double orderDiscount ;
  final double deliveryPrice ;
  final double taxAmount ;
final OrdersModel order ;
  const BuildContentTabBarViewOrderDetails(
      {super.key, required this.tabController, required this.isDarkMode, required this.orderDetails, required this.orderTotal, required this.totalProductsCount, required this.orderSavings, required this.orderSubtotal, required this.orderDiscount, required this.deliveryPrice, required this.taxAmount, required this.order});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: MediaQuery
            .of(context)
            .size
            .height * 0.4,
      ),
      child: SizedBox(
        height: MediaQuery
            .of(context)
            .size
            .height * 0.6,
        child: TabBarView(
          controller: tabController,
          children: [
            BuildProductsTabOrderDetails(isDarkMode: isDarkMode,
                orderDetails: orderDetails,
                orderTotal: orderTotal,
                totalProductsCount: totalProductsCount,
                orderSavings: orderSavings),
            BuildSummaryTabOrderDetails(isDarkMode: isDarkMode,
                order: order,
                orderSubtotal: orderSubtotal,
                orderDiscount: orderDiscount,
                deliveryPrice: deliveryPrice,
                taxAmount: taxAmount,
                orderTotal: orderTotal, orderDetails: orderDetails,),
          ],
        ),
      ),
    );
  }
}
