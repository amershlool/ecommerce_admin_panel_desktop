import 'package:adminluxeaura/view/widget/addProductDialog/addDetailsSupItem/build_form_field_sup_Item_dialog.dart';
import 'package:flutter/material.dart';

class BuildPriceStockTabSupItemDialog extends StatelessWidget {
  final TextEditingController supItemPriceController ;
  final TextEditingController supItemDiscountController ;
  final TextEditingController supItemCountSuperPriceController ;
  final TextEditingController supItemSuperPriceController ;
  final String calculateDiscountedPrice ;

  const BuildPriceStockTabSupItemDialog({super.key, required this.supItemPriceController, required this.supItemDiscountController, required this.calculateDiscountedPrice, required this.supItemCountSuperPriceController, required this.supItemSuperPriceController});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'الأسعار والمخزون',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'أدخل معلومات الأسعار والخصومات والمخزون',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),

        const SizedBox(height: 24),

        // Regular Price
        BuildFormFieldSupItemDialog(
          label: 'السعر الأساسي *',
          hintText: 'أدخل السعر الأساسي للمنتج',
          controller: supItemPriceController,
          prefixIcon:  'JD ',
        ),

        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: BuildFormFieldSupItemDialog(
                label: 'نسبة الخصم %',
                hintText: '0',
                controller: supItemDiscountController,
                suffixIcon: '%',
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'السعر بعد الخصم',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      calculateDiscountedPrice,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Super Price Section
        Text(
          'السعر الجماعي (سعر الجملة)',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'تحديد السعر الخاص عند شراء كمية معينة',
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey[600],
          ),
        ),

        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: BuildFormFieldSupItemDialog(
                label: 'الكمية المطلوبة',
                hintText: '0',
                controller: supItemCountSuperPriceController,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: BuildFormFieldSupItemDialog(
                label: 'السعر الجماعي',
                hintText: '0.00',
                controller: supItemSuperPriceController,
                prefixIcon:  "JD" ,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
