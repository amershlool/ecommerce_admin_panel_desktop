import 'package:adminluxeaura/controller/orders_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BuildStatCardOrdersTab extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final OrdersController ordersController;
  final bool isDarkMode ;


  const BuildStatCardOrdersTab({super.key, required this.title, required this.value, required this.icon, required this.color, required this.ordersController, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[800] : Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              Spacer(),
              if (ordersController.isUpdatingStatus)
                CupertinoActivityIndicator(),
              SizedBox(height: 10),
              Text(
                value,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : AppColor.black,
                ),
              ),
              SizedBox(width: 15),
              Text(
                title,
                style: TextStyle(
                  color: isDarkMode ? Colors.grey[400] : AppColor.grey,
                  fontSize: 12,
                ),
              ),

            ],
          ),
        ],
      ),
    );
  }
}
