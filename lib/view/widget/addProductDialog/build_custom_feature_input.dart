import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildCustomFeatureInput extends StatelessWidget {
  final TextEditingController customFeatureController;
  final bool isDarkMode;
  final Function(String) onAddFeature;

  const BuildCustomFeatureInput({
    super.key,
    required this.customFeatureController,
    required this.isDarkMode,
    required this.onAddFeature,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isDarkMode ? const Color(0xFF2D2D2D) : Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isDarkMode
              ? const Color(0xFF404040)
              : Colors.grey[300]!,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'إضافة ميزة مخصصة',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isDarkMode ? Colors.white : Colors.grey[800],
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: customFeatureController,
              decoration: InputDecoration(
                hintText: 'أدخل ميزة جديدة...',
                hintStyle: TextStyle(
                  color: isDarkMode ? Colors.grey[500] : Colors.grey[600],
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: isDarkMode
                        ? const Color(0xFF404040)
                        : Colors.grey[300]!,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: Colors.blueAccent,
                    width: 2,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: isDarkMode
                        ? const Color(0xFF404040)
                        : Colors.grey[300]!,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
              ),
              style: TextStyle(
                color: isDarkMode ? Colors.white : Colors.grey[800],
              ),
              maxLines: 2,
            ),

            const SizedBox(height: 16),

            Align(
              alignment: Alignment.centerLeft,
              child: ElevatedButton.icon(
                onPressed: () {
                  final feature = customFeatureController.text.trim();
                  if (feature.isNotEmpty) {
                    onAddFeature(feature);
                    Get.snackbar(
                      'نجاح',
                      'تمت إضافة الميزة: $feature',
                      backgroundColor: Colors.green,
                      colorText: Colors.white,
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  } else {
                    Get.snackbar(
                      'تنبيه',
                      'يرجى إدخال ميزة',
                      backgroundColor: Colors.orange,
                      colorText: Colors.white,
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  }
                },
                icon: const Icon(Icons.add_circle_outline, size: 18),
                label: const Text('إضافة الميزة'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}