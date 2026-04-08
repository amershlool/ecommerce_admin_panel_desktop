import 'package:adminluxeaura/controller/orders_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/orders_model.dart';
import 'package:adminluxeaura/view/widget/order/build_button_card_order_tab_bar.dart';
import 'package:flutter/material.dart';

class BuildActionButtonsCardOrders extends StatelessWidget {
  final OrdersModel order;
  final OrdersController ordersController;

  const BuildActionButtonsCardOrders({
    super.key,
    required this.order,
    required this.ordersController
  });

  @override
  Widget build(BuildContext context) {
    // طباعة الحالة للتتبع
    print('🔍 حالة الطلب #${order.ordersId}: ${order.ordersStatus}');

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // 1. إذا كان في انتظار الموافقة (-1)
        if (order.ordersStatus == -1)
          BuildButtonCardOrderTabBar(
            text: 'موافقة',
            icon: Icons.check,
            color: AppColor.secondaryColor,
            onTap: () => ordersController.approveOrder(order.ordersId.toString(), context),
          ),

        // 2. إذا كان قيد التنفيذ (0)  
        if (order.ordersStatus == 0)
          BuildButtonCardOrderTabBar(
            text: 'إرسال',
            icon: Icons.send,
            color: AppColor.primaryColor,
            onTap: () => ordersController.onTheWayOrder(order.ordersId.toString(), context),
          ),

       if (order.ordersStatus == 1)
          BuildButtonCardOrderTabBar(
            text: 'تسليم',
            icon: Icons.done_all,
            color: Colors.green,
            onTap: () => ordersController.deliveredOrder(order.ordersId.toString(), context),
          ),
        if (order.ordersStatus == -1 || order.ordersStatus == 0)
        BuildButtonCardOrderTabBar(
          text: 'إالغاء الطلب',
          icon: Icons.cancel_outlined ,
          color: AppColor.accentColor,
          onTap: () {
            ordersController.cancelOrder(order.ordersId.toString(), context);
          },
        ),
      ],
    );
  }
}