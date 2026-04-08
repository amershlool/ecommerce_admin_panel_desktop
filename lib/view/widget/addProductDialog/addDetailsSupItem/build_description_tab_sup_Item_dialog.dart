import 'package:adminluxeaura/view/widget/addProductDialog/addDetailsSupItem/build_text_area_sup_Item_dialog.dart';
import 'package:flutter/material.dart';

class BuildDescriptionTabSupItemDialog extends StatelessWidget {
  final TextEditingController supItemDescArController ;
  final TextEditingController subItemDescEnController ;
  const BuildDescriptionTabSupItemDialog({super.key, required this.supItemDescArController, required this.subItemDescEnController});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'الوصف التفصيلي',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'أضف وصفاً تفصيلياً للمنتج باللغتين العربية والإنجليزية',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),

        const SizedBox(height: 24),

        // Arabic Description
        BuildTextAreaSupItemDialog(
          label: 'الوصف بالعربي',
          hintText: 'أدخل وصفاً تفصيلياً للمنتج باللغة العربية...',
          controller: supItemDescArController,
          maxLines: 5,
        ),

        const SizedBox(height: 16),

        // English Description
        BuildTextAreaSupItemDialog(
          label: 'الوصف بالإنجليزي',
          hintText: 'Enter detailed product description in English...',
          controller: subItemDescEnController,
          maxLines: 5,
        ),
      ],
    );
  }
}
