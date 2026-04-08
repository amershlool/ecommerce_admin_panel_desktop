import 'package:adminluxeaura/core/constant/color.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class BuildImageCardProductDetails extends StatelessWidget {
  final String imageUrl;
  final int index;
  final bool isDarkMode;
  final List<String> localImages;

  final bool isEditing;

  final void Function()? onPressedDeleteImage;

  const BuildImageCardProductDetails({
    super.key,
    required this.imageUrl,
    required this.index,
    required this.isDarkMode,
    required this.isEditing,
    required this.onPressedDeleteImage, required this.localImages,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isDarkMode ? Colors.white24 : Colors.grey[300]!,
            ),
            color: isDarkMode ? Colors.grey[800] : Colors.white,
          ),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    ),
                    color: isDarkMode ? Colors.grey[700] : Colors.grey[200],
                  ),
                  child: Center(
                    child: CachedNetworkImage(
                      imageUrl: imageUrl,
                      imageBuilder: (context, imageProvider) => Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: imageProvider,
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      placeholder: (context, url) =>
                          const Center(child: CircularProgressIndicator()),
                      errorWidget: (context, url, error) => Center(
                        child: Icon(
                          Icons.broken_image,
                          size: 80,
                          color: isDarkMode
                              ? Colors.white30
                              : Colors.grey[400],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  'صورة ${index + 1}',
                  style: TextStyle(
                    fontSize: 11,
                    color: isDarkMode ? Colors.white60 : Colors.grey[600],
                  ),
                ),
              ),
            ],
          ),
        ),
        if (isEditing)
          Positioned(
            top: 8,
            left: 8,
            child: IconButton(
              icon: Icon(Icons.delete, size: 16, color: AppColor.dangerColor),
              onPressed:  onPressedDeleteImage,
            ),
          ),
      ],
    );
  }
}
