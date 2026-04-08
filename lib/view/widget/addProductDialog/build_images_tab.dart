import 'dart:io';
import 'package:adminluxeaura/controller/add_item_controller.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/build_image_gallery.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/build_image_upload_buttons.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class BuildImagesTab extends StatelessWidget {
  final bool isDarkMode;
  final ImagePicker picker;
  final Function(List<File>) onImagesSelected;
  final Function(File) onSetMainImage;
  final Function(int, BuildContext) onOpenImageDetails;
  final Function(int) onRemoveImage;

  const BuildImagesTab({
    super.key,
    required this.isDarkMode,
    required this.picker,
    required this.onImagesSelected,
    required this.onSetMainImage,
    required this.onOpenImageDetails,
    required this.onRemoveImage,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AddItemControllerImp>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'صور المنتج',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : Colors.grey[800],
            ),
          ),

          const SizedBox(height: 8),

          Text(
            'أضف صوراً توضيحية للمنتج (يجب أن تكون الصورة الرئيسية أول صورة)',
            style: TextStyle(
              fontSize: 14,
              color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
            ),
          ),

          const SizedBox(height: 20),

          // أزرار رفع الصور
          BuildImageUploadButtons(
            picker: picker,
            onImagesSelected: onImagesSelected,
            onSetMainImage: onSetMainImage,
          ),

          const SizedBox(height: 20),

          // معرض الصور المرفوعة
          GetBuilder<AddItemControllerImp>(
              builder: (controller) {
                return BuildImageGallery(
                  selectedImages: controller.additionalImages,
                  mainImage: controller.mainImage,
                  isDarkMode: isDarkMode,
                  onOpenImageDetails: onOpenImageDetails,
                  onRemoveImage: onRemoveImage,
                  onSetAsMain: onSetMainImage,
                );
              }
          ),

          const SizedBox(height: 20),

          // عرض الصورة الرئيسية إذا كانت موجودة
          if (controller.mainImage != null) ...[
            Text(
              'الصورة الرئيسية:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.grey[800],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue, width: 2),
              ),
              child: Image.file(
                controller.mainImage!,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ],
      ),
    );
  }
}