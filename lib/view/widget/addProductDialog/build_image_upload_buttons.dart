import 'dart:io';
import 'package:adminluxeaura/controller/add_item_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class BuildImageUploadButtons extends StatelessWidget {
  final ImagePicker picker;
  final Function(List<File>) onImagesSelected;
  final Function(File) onSetMainImage;

  const BuildImageUploadButtons({
    super.key,
    required this.picker,
    required this.onImagesSelected,
    required this.onSetMainImage,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => pickImage(ImageSource.gallery),
            icon: const Icon(Icons.photo_library, size: 20),
            label: const Text('رفع من المعرض'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),

        const SizedBox(width: 16),

        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => pickImage(ImageSource.camera),
            icon: const Icon(Icons.camera_alt, size: 20),
            label: const Text('التقاط صورة'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await picker.pickImage(source: source);
      if (pickedFile != null) {
        final file = File(pickedFile.path);
        final controller = Get.find<AddItemControllerImp>();

        // إذا كانت هذه أول صورة، اجعلها رئيسية
        if (controller.additionalImages.isEmpty && controller.mainImage == null) {
          onSetMainImage(file);
        }else{
          onImagesSelected([file]);

        }


        Get.snackbar(
          'نجاح',
          'تم رفع الصورة بنجاح',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        'خطأ',
        'هناك خطأ في رفع الصورة: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}