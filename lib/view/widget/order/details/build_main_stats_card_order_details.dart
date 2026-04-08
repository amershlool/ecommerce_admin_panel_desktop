import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/orders_model.dart';
import 'package:adminluxeaura/view/widget/order/details/build_stat_card_order_details.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class BuildMainStatsCardOrderDetails extends StatelessWidget {
  final OrdersModel order;
  final bool isDarkMode;
  final double orderDiscount ;
  final double orderSubtotal ;
  final int totalProductsCount ;
  final double totalItems ;
  final double orderTotal ;
  final double orderSavings ;

  const BuildMainStatsCardOrderDetails({super.key, required this.order, required this.isDarkMode, required this.orderDiscount, required this.orderSubtotal, required this.totalProductsCount, required this.totalItems, required this.orderTotal, required this.orderSavings});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDarkMode
              ? [
            Colors.grey[800]!,
            Colors.grey[900]!,
          ]
              : [
            AppColor.primaryColor.withValues(alpha:0.05),
            Colors.white,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDarkMode ? Colors.grey[700]! : Colors.grey[200]!,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                CircularPercentIndicator(
                  radius: 40,
                  lineWidth: 8,
                  percent: (orderDiscount / orderSubtotal).clamp(0.0, 1.0),
                  center: Text(
                    '${((orderDiscount / orderSubtotal) * 100).toStringAsFixed(0)}%',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.white : AppColor.primaryColor,
                    ),
                  ),
                  progressColor: Colors.green,
                  backgroundColor: isDarkMode ? Colors.grey[700]! : Colors.grey[200]!,
                ),
                const SizedBox(height: 10),
                Text(
                  'نسبة الخصم',
                  style: TextStyle(
                    fontSize: 12,
                    color: isDarkMode ? Colors.grey[400] : AppColor.grey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              children: [
                BuildStatCardOrderDetails(
                  icon: Icons.shopping_bag,
                  value: totalProductsCount.toString(),
                  label: 'المنتجات',
                  color: Colors.blue, isDarkMode: isDarkMode,
                ),
                const SizedBox(height: 10),
                BuildStatCardOrderDetails(
                  icon: Icons.category,
                  value: totalItems.toStringAsFixed(0),
                  label: 'الأنواع',
                  color: Colors.purple, isDarkMode: isDarkMode,
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: AppColor.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: AppColor.primaryColor.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'الإجمالي',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColor.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${orderTotal.toStringAsFixed(2)} JD',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColor.primaryColor,
                    ),
                  ),
                  if (orderSavings > 0)
                    Column(
                      children: [
                        const SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${orderSavings.toStringAsFixed(2)} JD',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.green,
                              ),
                            ),

                            Text(
                              ' :  تم خصم مبلغ',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
