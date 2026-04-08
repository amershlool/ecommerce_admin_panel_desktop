import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/addCategoryDialog/build_action_buttons.dart';
import 'package:adminluxeaura/view/widget/addCategoryDialog/build_card_category_descriptions.dart';
import 'package:adminluxeaura/view/widget/addCategoryDialog/build_card_category_names.dart';
import 'package:adminluxeaura/view/widget/addCategoryDialog/build_error_banner.dart';
import 'package:adminluxeaura/view/widget/addCategoryDialog/build_header.dart';
import 'package:adminluxeaura/view/widget/addCategoryDialog/build_image_upload_section.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class AddCategoryDialog extends StatefulWidget {
  final Function(Map<String, dynamic>) onSave;
  final bool isDarkMode;

  const AddCategoryDialog({
    super.key,
    required this.onSave,
    required this.isDarkMode,
  });

  @override
  _AddCategoryDialogState createState() => _AddCategoryDialogState();
}

class _AddCategoryDialogState extends State<AddCategoryDialog>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameArController = TextEditingController();
  final TextEditingController nameEnController = TextEditingController();
  final TextEditingController descriptionArController = TextEditingController();
  final TextEditingController descriptionEnController = TextEditingController();

  File? selectedImage;
  final ImagePicker _picker = ImagePicker();
  bool _isLoading = false;
  String? imageError;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;


  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.all(20),
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Container(
            constraints: BoxConstraints(
              maxWidth: 650,
              maxHeight: MediaQuery.of(context).size.height * 0.85,
            ),
            decoration: BoxDecoration(
              color: widget.isDarkMode
                  ? Color(0xFF1E1E2E)
                  : AppColor.background,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppColor.black.withValues(alpha: 0.25),
                  blurRadius: 40,
                  spreadRadius: -5,
                  offset: Offset(0, 20),
                ),
              ],
              border: Border.all(
                color: widget.isDarkMode
                    ? AppColor.primaryColor.withValues(alpha: 0.2)
                    : AppColor.coldOrange.withValues(alpha: 0.5),
                width: 1,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header with Gradient
                BuildHeader(isDarkMode: widget.isDarkMode),

                // Form Content
                Expanded(
                  child: SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(28),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Image Upload Section
                          BuildImageUploadSection(
                            isDarkMode: widget.isDarkMode,
                            selectedImage: selectedImage,
                          ),

                          SizedBox(height: 10),

                          // Category Names in a Card
                          BuildCardCategoryNames(
                            isDarkMode: widget.isDarkMode,
                            nameArController: nameArController,
                            nameEnController: nameEnController,
                          ),
                          SizedBox(height: 10),

                          // Descriptions in a Card
                          BuildCardCategoryDescriptions(
                            isDarkMode: widget.isDarkMode,
                            descriptionArController: descriptionArController,
                            descriptionEnController: descriptionEnController,
                          ),
                          SizedBox(height: 32),

                          // Validation Errors
                          if (imageError != null) ...[
                            BuildErrorBanner(
                              imageError: imageError!,
                              onPressed: () {
                                setState(() {
                                  imageError = null;
                                });
                              },
                            ),
                            SizedBox(height: 20),
                          ],

                          // Progress Indicator and Buttons
                          BuildActionButtons(
                            isLoading: _isLoading,
                            onPressedSave: () {
                              saveCategory();
                            },
                            isDarkMode: widget.isDarkMode,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1200,
      );

      if (image != null) {
        final file = File(image.path);
        final size = await file.length();

        if (size > 5 * 1024 * 1024) {
          setState(() {
            imageError =
                'حجم الصورة كبير جداً. الحد الأقصى المسموح به هو 5 ميجابايت';
          });
          return;
        }

        setState(() {
          selectedImage = file;
          imageError = null;
        });
      }
    } catch (e) {
      setState(() {
        imageError = 'حدث خطأ غير متوقع أثناء اختيار الصورة';
      });
    }
  }

  Future<void> saveCategory() async {
    if (_formKey.currentState!.validate()) {
      if (selectedImage != null) {
        final size = await selectedImage!.length();
        if (size > 5 * 1024 * 1024) {
          setState(() {
            imageError =
                'حجم الصورة كبير جداً. الحد الأقصى المسموح به هو 5 ميجابايت';
          });
          return;
        }
      }

      setState(() => _isLoading = true);

      await Future.delayed(Duration(milliseconds: 800));

      final categoryData = {
        'categories_name_ar': nameArController.text,
        'categories_name_en': nameEnController.text,
        'categories_description_ar': descriptionArController.text,
        'categories_description_en': descriptionEnController.text,
        'categories_imageURL': selectedImage?.path,
        'categories_createdAt': DateTime.now().toIso8601String(),
        'categories_updatedAt': DateTime.now().toIso8601String(),
      };

      widget.onSave(categoryData);

      setState(() => _isLoading = false);
      Navigator.pop(context);
    }
  }
}
