import 'dart:io';
import 'package:adminluxeaura/view/widget/addProductDialog/build_image_item.dart';
import 'package:flutter/material.dart';

class BuildImageGallery extends StatelessWidget {
  final bool isDarkMode;
  final List<File> selectedImages;
  final File? mainImage;
  final Function(int, BuildContext) onOpenImageDetails;
  final Function(int) onRemoveImage;
  final Function(File) onSetAsMain;

  const BuildImageGallery({
    super.key,
    required this.selectedImages,
    required this.isDarkMode,
    required this.mainImage,
    required this.onOpenImageDetails,
    required this.onRemoveImage,
    required this.onSetAsMain,
  });

  @override
  Widget build(BuildContext context) {
    if (selectedImages.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.photo_library_outlined,
              size: 80,
              color: isDarkMode ? Colors.grey[700] : Colors.grey[300],
            ),
            const SizedBox(height: 16),
            Text(
              'لم يتم رفع أي صور بعد',
              style: TextStyle(
                fontSize: 16,
                color: isDarkMode ? Colors.grey[500] : Colors.grey[600],
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'الصور الفرعية (${selectedImages.length})',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isDarkMode ? Colors.white : Colors.grey[800],
          ),
        ),

        const SizedBox(height: 16),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.1,
          ),
          itemCount: selectedImages.length,
          itemBuilder: (context, index) {
            final isMain = mainImage != null &&
                selectedImages[index].path == mainImage!.path;

            return BuildImageItem(
              image: selectedImages[index],
              isDarkMode: isDarkMode,
              isMainImage: isMain,
              imageIndex: index, // ⬅️ أضفنا هذا
              onSetAsMain: () => onSetAsMain(selectedImages[index]),
              onOpenDetails: () => onOpenImageDetails(index, context),
              onRemove: () => onRemoveImage(index),
              hideColorSizeOptions: isMain, // إخفاء الخيارات إذا كانت رئيسية

            );
          },
        ),
      ],
    );
  }
}