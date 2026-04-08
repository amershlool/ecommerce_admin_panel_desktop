import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildAddSizeForm extends StatelessWidget {
  final bool isDarkMode;

  final TextEditingController? sizeNameController;

  const BuildAddSizeForm({
    super.key,
    required this.isDarkMode,
    required this.sizeNameController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[800] : Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'إضافة مقاس جديد',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isDarkMode ? Colors.white : Colors.grey[800],
            ),
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: sizeNameController,
                  decoration: InputDecoration(
                    labelText: 'اسم المقاس (مثل: S, M, L, XL)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 16),

              ElevatedButton.icon(
                onPressed: _addSize,
                icon: const Icon(Icons.add, size: 18),
                label: const Text('إضافة المقاس'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _addSize() {
    if (sizeNameController!.text.isEmpty) {
      Get.snackbar(
        'خطأ',
        'يرجى ملء جميع حقول المقاس',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    } else {}
  }
}
