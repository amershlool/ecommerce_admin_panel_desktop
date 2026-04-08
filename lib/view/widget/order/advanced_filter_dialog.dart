import 'package:adminluxeaura/controller/orders_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdvancedFilterDialog extends StatelessWidget {
  final bool isDarkMode;

  const AdvancedFilterDialog({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {

    return GetBuilder<OrdersController>(
      builder: (controller) {
        return AlertDialog(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('تصفية متقدمة'),
              IconButton(
                icon: Icon(Icons.close),
                onPressed: () => Get.back(),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Price Range
                Text('نطاق السعر:', style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        decoration: InputDecoration(
                          labelText: 'من',
                          prefixText: 'ر.س ',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        decoration: InputDecoration(
                          labelText: 'إلى',
                          prefixText: 'ر.س ',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),

                // Items Count
                Text('عدد المنتجات:', style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        decoration: InputDecoration(
                          labelText: 'الحد الأدنى',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        decoration: InputDecoration(
                          labelText: 'الحد الأقصى',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),

                // Payment Method
                Text('طريقة الدفع:', style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: [
                    FilterChip(
                      label: Text('كاش'),
                      selected: false,
                      onSelected: (_) {},
                    ),
                    FilterChip(
                      label: Text('بطاقة ائتمان'),
                      selected: false,
                      onSelected: (_) {},
                    ),
                    FilterChip(
                      label: Text('محفظة إلكترونية'),
                      selected: false,
                      onSelected: (_) {},
                    ),
                  ],
                ),
                SizedBox(height: 20),

                // Order Type
                Text('نوع الطلب:', style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                DropdownButtonFormField(
                  items: [
                    DropdownMenuItem(value: 'all', child: Text('الكل')),
                    DropdownMenuItem(value: 'normal', child: Text('عادي')),
                    DropdownMenuItem(value: 'express', child: Text('سريع')),
                  ],
                  onChanged: (_) {},
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                // Reset all filters
                controller.searchOrders('');
                controller.setStatusFilter(-2);
                controller.setDateRange(null);
                Get.back();
              },
              child: Text('إعادة تعيين'),
            ),
            ElevatedButton(
              onPressed: () {
                // Apply advanced filters
                Get.back();
              },
              child: Text('تطبيق'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primaryColor,
              ),
            ),
          ],
        );
      },
    );
  }
}