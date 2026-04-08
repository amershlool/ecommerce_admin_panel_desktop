import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildTabsProductDetails extends StatelessWidget {
  final bool isDarkMode ;
  final TabController? tabControllerProductDetails ;
  const BuildTabsProductDetails({super.key, required this.isDarkMode,required this.tabControllerProductDetails});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1A1A22) : Colors.grey[50],
        border: Border(
          bottom: BorderSide(
            color: isDarkMode ? Colors.white12 : Colors.grey[200]!,
          ),
        ),
      ),
      child: TabBar(
        controller: tabControllerProductDetails,
        indicatorColor: AppColor.primaryColor,
        indicatorWeight: 3,
        indicatorSize: TabBarIndicatorSize.label,
        labelColor: isDarkMode ? Colors.white : AppColor.primaryColor,
        unselectedLabelColor: isDarkMode
            ? Colors.white60
            : Colors.grey[600],
        labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        unselectedLabelStyle: const TextStyle(fontSize: 13),
        tabs: const [
          Tab(
            text: 'المعلومات الأساسية',
            icon: Icon(Icons.info_outline, size: 18),
          ),
          Tab(
            text: 'الصور',
            icon: Icon(Icons.photo_library_outlined, size: 18),
          ),
          Tab(
            text: 'الألوان والمقاسات',
            icon: Icon(Icons.palette_outlined, size: 18),
          ),
          Tab(
            text: 'التسعير والمخزون',
            icon: Icon(Icons.attach_money, size: 18),
          ),
        ],
      ),
    );
  }
}
