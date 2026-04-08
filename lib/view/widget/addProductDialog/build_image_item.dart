import 'dart:io';
import 'package:adminluxeaura/controller/add_item_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class BuildImageItem extends StatefulWidget {
  final File image;
  final bool isDarkMode;
  final bool isMainImage;
  final int imageIndex;
  final VoidCallback onSetAsMain;
  final VoidCallback onOpenDetails;
  final VoidCallback onRemove;
  final bool hideColorSizeOptions;

  const BuildImageItem({
    super.key,
    required this.image,
    required this.isDarkMode,
    required this.isMainImage,
    required this.imageIndex,
    required this.onSetAsMain,
    required this.onOpenDetails,
    required this.onRemove,
    this.hideColorSizeOptions = false,
  });

  @override
  State<BuildImageItem> createState() => _BuildImageItemState();
}

class _BuildImageItemState extends State<BuildImageItem> {

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {


    return Container(
      decoration: BoxDecoration(
        color: widget.isDarkMode ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 12,
            spreadRadius: 1,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: widget.isMainImage
              ? Colors.blueAccent.withOpacity(0.3)
              : Colors.transparent,
          width: widget.isMainImage ? 2 : 0,
        ),
      ),
      child: Column(
        children: [
          //  مساحة الصورة
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(15),
                ),
                child: Image.file(
                  widget.image,
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 30,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.3),
                      ],
                    ),
                  ),
                ),
              ),
              if (widget.isMainImage)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.blueAccent,
                          Colors.blueAccent.withOpacity(0.8),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blueAccent.withOpacity(0.3),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star, size: 12, color: Colors.white),
                        const SizedBox(width: 4),
                        Text(
                          'رئيسية',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              Positioned(
                top: 8,
                right: 8,
                child: Row(
                  children: [
                    if (!widget.isMainImage)
                      IconButton(
                        onPressed: widget.onSetAsMain,
                        icon: const Icon(Icons.star_border, size: 18),
                        color: Colors.white,
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.black.withOpacity(0.5),
                          padding: const EdgeInsets.all(6),
                          minimumSize: Size.zero,
                        ),
                      ),
                    IconButton(
                      onPressed: () {
                        Get.defaultDialog(
                          title: "تأكيد الحذف",
                          middleText: "هل تريد حذف هذه الصورة؟",
                          textConfirm: "نعم",
                          textCancel: "لا",
                          confirmTextColor: Colors.white,
                          onConfirm: () {
                            widget.onRemove();
                            Get.back();
                          },
                        );
                      },
                      icon: const Icon(Icons.delete, size: 18),
                      color: Colors.white,
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.red.withOpacity(0.5),
                        padding: const EdgeInsets.all(6),
                        minimumSize: Size.zero,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          //   رسالة تحت الصورة الرئيسية
          if (widget.isMainImage)
            Column(
              children: [
                SizedBox(height: 10,),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent.withOpacity(0.1),
                    border: const Border(
                      top: BorderSide(color: Colors.blueAccent, width: 1),
                      bottom: BorderSide(color: Colors.blueAccent, width: 1),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 14,
                        color: Colors.blueAccent,
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          '⚠️ هذه الصورة الرئيسية - معلوماتها ستكون من المعلومات الأساسية للمنتج',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.blueAccent,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

          if (!widget.hideColorSizeOptions && !widget.isMainImage)

                  // زر إضافة التفاصيل
                  Column(
                    children: [
                      SizedBox(height: 10,),
                      InkWell(
                        onTap: widget.onOpenDetails,
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColor.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: AppColor.primaryColor.withOpacity(0.3),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_circle_outline,
                                color: AppColor.primaryColor,
                                size: 18,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                "إضافة تفاصيل",
                                style: TextStyle(
                                  color: AppColor.primaryColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
    );
  }
}