import 'package:adminluxeaura/controller/orders_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/orders_model.dart';
import 'package:adminluxeaura/view/widget/order/build_action_buttons_card_orders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildOrderCardTabBar extends StatelessWidget {
  final OrdersModel order;
 final OrdersController ordersController;
  final bool isDarkMode ;
  const BuildOrderCardTabBar({super.key, required this.order, required this.ordersController, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: InkWell(
        onTap: ()async {
          final OrdersController controller = Get.find<OrdersController>();
          await controller.showOrderDetailsDialog(context, order);
        },
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: order.statusColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(order.statusIcon, color: order.statusColor, size: 20),
                      ),
                      SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '#${order.ordersId}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: isDarkMode ? Colors.white : AppColor.black,
                            ),
                          ),
                          Text(
                            order.formattedDate,
                            style: TextStyle(
                              color: AppColor.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Chip(
                    label: Text(
                      order.statusText,
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                    backgroundColor: order.statusColor,
                  ),
                ],
              ),
              SizedBox(height: 15),
                Divider(),
                BuildActionButtonsCardOrders(order: order,ordersController:  ordersController),
            ],
          ),
        ),
      ),
    );
  }
}
