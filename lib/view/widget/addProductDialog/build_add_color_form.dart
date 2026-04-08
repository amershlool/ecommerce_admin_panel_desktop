import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildAddColorForm extends StatelessWidget {
  final bool isDarkMode;

  final TextEditingController? colorNameController;

  final TextEditingController? colorHexController;

  const BuildAddColorForm({
    super.key,
    required this.isDarkMode,
    required this.colorNameController,
    required this.colorHexController,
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
            'إضافة لون جديد',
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
                  controller: colorNameController,
                  decoration: InputDecoration(
                    labelText: 'اسم اللون',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: TextField(
                  controller: colorHexController,
                  decoration: InputDecoration(
                    labelText: 'كود اللون (مثل #FF0000)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefix: Container(
                      width: 20,
                      height: 20,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        color: getColorFromHex(colorHexController!.text),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: Colors.grey),
                      ),
                    ),
                  ),
                  onChanged: (value) {},
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Align(
            alignment: Alignment.centerLeft,
            child: ElevatedButton.icon(
              onPressed: _addColor,
              icon: const Icon(Icons.add, size: 18),
              label: const Text('إضافة اللون'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _addColor() {
    if (colorNameController!.text.isEmpty || colorHexController!.text.isEmpty) {
      Get.snackbar(
        'خطأ',
        'يرجى ملء جميع حقول اللون',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    } else {
      ////////--------------------------
    }
  }
}

Color getColorFromHex(String hexColor) {
  if (hexColor.isEmpty || !hexColor.startsWith('#')) {
    return Colors.grey;
  }

  try {
    return Color(int.parse(hexColor.substring(1, 7), radix: 16) + 0xFF000000);
  } catch (e) {
    return Colors.grey;
  }
}
