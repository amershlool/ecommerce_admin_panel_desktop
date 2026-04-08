import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildHeader extends StatelessWidget {
  final bool isDarkMode;

  final TabController? controller;

  const BuildHeader({
    super.key,
    required this.isDarkMode,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'إضافة منتج جديد',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.grey[800],
                ),
              ),
              IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: Icon(
                  Icons.close,
                  color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
            ],
          ),
        ),

        TabBar(
          controller: controller,
          isScrollable: false,
          indicatorSize: TabBarIndicatorSize.label,
          indicatorColor: AppColor.primaryColor,
          labelColor: AppColor.primaryColor,
          unselectedLabelColor: isDarkMode
              ? Colors.grey[400]
              : Colors.grey[600],
          tabs: const [
            Tab(icon: Icon(Icons.info, size: 20), text: 'المعلومات الأساسية'),
            Tab(
              icon: Icon(Icons.featured_play_list, size: 20),
              text: 'المواصفات',
            ),
            Tab(
              icon: Icon(Icons.tune, size: 20),
              text: 'الميزات',
            ),
            Tab(icon: Icon(Icons.photo_library, size: 20), text: 'الصور'),
          ],
        ),
      ],
    );
  }
}
