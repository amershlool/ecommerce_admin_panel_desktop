import 'dart:io';

import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/addCategoryDialog/build_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class BuildImageUploadSection extends StatelessWidget {
  final bool isDarkMode;
  final ImagePicker? picker = ImagePicker();

  late final String? imageError;

  late final File? selectedImage;

  BuildImageUploadSection({
    super.key,
    required this.isDarkMode,
    required this.selectedImage,
    this.imageError,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'صورة القسم',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: isDarkMode ? Colors.white : AppColor.black,
          ),
        ),
        SizedBox(height: 20),

        Container(
          height: 250,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selectedImage != null
                  ? AppColor.primaryColor.withValues(alpha: 0.4)
                  : AppColor.grey.withValues(alpha: 0.2),
              width: 2,
            ),
            color: isDarkMode ? Color(0xFF2D2D44) : AppColor.background2,
            boxShadow: selectedImage != null
                ? [
                    BoxShadow(
                      color: AppColor.primaryColor.withValues(alpha: 0.1),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ]
                : [],
          ),
          child: selectedImage != null
              ? Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.file(
                        selectedImage!,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: AppColor.coldOrange2.withValues(alpha: 0.3),
                            child: Center(
                              child: Icon(
                                Icons.broken_image,
                                size: 60,
                                color: AppColor.grey,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Positioned(
                      top: 14,
                      right: 14,
                      child: BuildIconButton(
                        icon: Icons.edit_rounded,
                        label: 'تغيير',
                        onPressed: () {
                          pickImage();
                        },
                      ),
                    ),
                    Positioned(
                      top: 14,
                      left: 14,
                      child: BuildIconButton(
                        icon: Icons.delete_rounded,
                        label: 'حذف',
                        onPressed: () {
                          selectedImage = null;
                        },
                      ),
                    ),
                  ],
                )
              : InkWell(
                  onTap: pickImage,
                  borderRadius: BorderRadius.circular(16),
                  highlightColor: AppColor.primaryColor.withValues(alpha: 0.1),
                  splashColor: AppColor.primaryColor.withValues(alpha: 0.2),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(30),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: [
                                  AppColor.hotRed2.withValues(alpha: 0.1),
                                  AppColor.coldOrange2.withValues(alpha: 0.1),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              border: Border.all(
                                color: AppColor.primaryColor.withValues(alpha: 0.3),
                                width: 2,
                              ),
                            ),
                            child: Icon(
                              Icons.cloud_upload_rounded,
                              size: 48,
                              color: AppColor.primaryColor,
                            ),
                          ),
                          SizedBox(height: 20),
                          Text(
                            'اسحب وأفلت أو انقر لرفع صورة',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: AppColor.primaryColor,
                              letterSpacing: -0.3,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'PNG, JPG, WebP - الحد الأقصى 5 ميجابايت',
                            style: TextStyle(fontSize: 13, color: isDarkMode ? AppColor.grey.withValues(alpha: 0.8) : AppColor.darkGray),
                          ),
                          SizedBox(height: 8),
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 40),
                            height: 4,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              gradient: LinearGradient(
                                colors: [
                                  AppColor.hotRed2.withValues(alpha: 0.3),
                                  AppColor.coldOrange2.withValues(alpha: 0.3),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  Future<void> pickImage() async {
    try {
      final XFile? image = await picker?.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1200,
      );

      if (image != null) {
        final file = File(image.path);
        final size = await file.length();

        if (size > 5 * 1024 * 1024) {
          imageError =
              'حجم الصورة كبير جداً. الحد الأقصى المسموح به هو 5 ميجابايت';
          return;
        }

        selectedImage = file;
        imageError = null;
      }
    } catch (e) {
      imageError = 'حدث خطأ غير متوقع أثناء اختيار الصورة';
    }
  }
}
