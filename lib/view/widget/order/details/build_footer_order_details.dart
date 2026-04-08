import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildFooterOrderDetails extends StatelessWidget {
  final bool isDarkMode ;
  final double  orderTotal ;
  final double  orderSavings ;
  const BuildFooterOrderDetails({super.key, required this.isDarkMode, required this.orderTotal, required this.orderSavings});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[900] : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDarkMode ? Colors.grey[800]! : Colors.grey[100]!,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'الإجمالي النهائي',
                style: TextStyle(
                  fontSize: 14,
                  color: isDarkMode ? Colors.grey[400] : AppColor.grey,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${orderTotal.toStringAsFixed(2)} JD',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColor.primaryColor,
                ),
              ),
              if (orderSavings > 0)
                Text(
                  ' JD وفرت ${orderSavings.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 12, color: Colors.green),
                ),
            ],
          ),
          ElevatedButton.icon(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back, size: 20),
            label: const Text('الخروج'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              shadowColor: AppColor.primaryColor.withValues(alpha: 0.3),
            ),
          ),
        ],
      ),
    );
  }
}
