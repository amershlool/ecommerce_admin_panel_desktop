import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildPriceItemSummaryTabOrderDetails extends StatelessWidget {
 final  String label;
   final   double amount;
 final bool isDiscount ;
final  bool isTotal ;
final bool isDarkMode ;

  const BuildPriceItemSummaryTabOrderDetails({super.key, required this.label, required this.amount,  this.isDiscount =false,  this.isTotal =false, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              color: isTotal
                  ? AppColor.primaryColor
                  : isDiscount
                  ? Colors.green
                  : (isDarkMode ? Colors.grey[400] : AppColor.grey),
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            '${isDiscount && amount > 0 ? '-' : ''}${amount.abs().toStringAsFixed(2)} JD',
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
              color: isTotal
                  ? AppColor.primaryColor
                  : isDiscount
                  ? Colors.green
                  : (isDarkMode ? Colors.white : AppColor.black),
            ),
          ),
        ],
      ),
    );
  }
}
