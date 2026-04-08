import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildStockStatusProductDetails extends StatelessWidget {
  final TextEditingController  stockController ;
  const BuildStockStatusProductDetails({super.key, required this.stockController});

  @override
  Widget build(BuildContext context) {

    final stock = int.tryParse(stockController.text) ?? 0;

    Color statusColor;
    String statusText;

    if (stock == 0) {
      statusColor = AppColor.dangerColor;
      statusText = 'غير متوفر';
    } else if (stock <= 10) {
      statusColor = AppColor.accentColor;
      statusText = 'كمية محدودة';
    } else {
      statusColor = AppColor.secondaryColor;
      statusText = 'متوفر';
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: statusColor.withOpacity(0.3)),
        color: statusColor.withValues(alpha: 0.1),
      ),
      child: Row(
        children: [
          Icon(
            stock == 0 ? Icons.error_outline : Icons.inventory,
            color: statusColor,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'حالة المخزون: $statusText',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: statusColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
