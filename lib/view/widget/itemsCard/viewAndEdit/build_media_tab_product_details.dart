import 'dart:io';

import 'package:adminluxeaura/controller/product_details_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/product_details_model.dart';
import 'package:adminluxeaura/linkapi.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_add_image_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_image_card_product_details.dart';
import 'package:adminluxeaura/view/widget/itemsCard/viewAndEdit/build_section_information_card_product_details.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildMediaTabProductDetails extends StatelessWidget {
  final bool isDarkMode;
  final String mainImage;
  final void Function()? onPressedEditImage;

  final int itemImageCount;
  final bool isEditing;

  final List<ImagesModel> productImages;

  const BuildMediaTabProductDetails({
    super.key,
    required this.isDarkMode,
    required this.onPressedEditImage,
    required this.itemImageCount,
    required this.isEditing,
    required this.productImages,
    required this.mainImage,
  });

  @override
  Widget build(BuildContext context) {
    ProductDetailsControllerImp productDetailsControllerImp = Get.find();
    return Padding(
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Main Image Card
            BuildSectionInformationCardProductDetails(
              title: 'الصورة الرئيسية',
              icon: Icons.photo,
              isDarkMode: isDarkMode,
              children: [
                Container(
                  height: 300,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isDarkMode ? Colors.white24 : Colors.grey[300]!,
                    ),
                    color: isDarkMode ? Colors.grey[900] : Colors.grey[50],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 200,
                        width: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isDarkMode
                                ? Colors.white24
                                : Colors.grey[300]!,
                          ),
                          color: isDarkMode
                              ? Colors.grey[900]
                              : Colors.grey[50],
                        ),
                        child: CachedNetworkImage(
                          imageUrl: "${AppLink.imageItems}/$mainImage",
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
                      const SizedBox(height: 16),
                      Text(
                        'الصورة الرئيسية للمنتج',
                        style: TextStyle(
                          fontSize: 14,
                          color: isDarkMode ? Colors.white70 : Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton.icon(
                        onPressed: onPressedEditImage,
                        icon: const Icon(Icons.photo_library),
                        label: const Text('تغيير الصورة'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.primaryColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Image Gallery Card
            BuildSectionInformationCardProductDetails(
              title: 'صور المنتج الإضافية',
              icon: Icons.collections,
              isDarkMode: isDarkMode,
              children: [
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1,
                  ),
                  itemCount:
                      productImages.length ,
                  itemBuilder: (context, index) {

                    // صور السيرفر

                      final image = productImages[index];
                      return BuildImageCardProductDetails(
                        imageUrl: "${AppLink.imageItems}/${image.imageUrl!}",
                        index: index,
                        isDarkMode: isDarkMode,
                        isEditing: isEditing,
                        onPressedDeleteImage: () {
                          productDetailsControllerImp.deleteImage(
                            index,
                            context,
                            isDarkMode,
                            image.imageUrl.toString(),
                          );
                        },
                        localImages: productDetailsControllerImp.localImages,
                      );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
