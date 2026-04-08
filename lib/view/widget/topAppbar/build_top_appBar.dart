import 'package:adminluxeaura/controller/home_controller.dart';
import 'package:adminluxeaura/view/widget/topAppbar/build_top_bar_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildTopAppbar extends StatelessWidget {
  final bool isDarkMode;

  const BuildTopAppbar({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    HomeControllerImp homeControllerImp = Get.find();
    return Container(
      padding: EdgeInsets.only(left: 16, right: 16, bottom: 5),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[850] : Colors.white,
        border: Border(
          bottom: BorderSide(
            color: isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // شريط البحث
          Expanded(
            child: Container(
              height: 40,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.grey[800] : Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                onChanged: (value) {},
                decoration: InputDecoration(
                  hintText: 'Search orders, products, customers...',
                  hintStyle: TextStyle(
                    color: isDarkMode ? Colors.grey[400] : Colors.grey[500],
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: isDarkMode ? Colors.grey[400] : Colors.grey[500],
                    size: 20,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 8),
                  suffixIcon: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.clear,
                      color: isDarkMode ? Colors.grey[400] : Colors.grey[500],
                      size: 18,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // أزرار الإجراءات السريعة
          InkWell(
            child: BuildTopBarButton(
              icon: Icons.refresh,
              tooltip: 'Refresh App',
            ),
            onTap: () {
              homeControllerImp.refreshAllControllers();
            },
          ),
          BuildTopBarButton(icon: Icons.calendar_today, tooltip: 'Calendar'),
          BuildTopBarButton(
            icon: Icons.message,
            tooltip: 'Messages',
            badgeCount: 3,
          ),

          const SizedBox(width: 16),

          // أزرار التحكم
          IconButton(
            onPressed: () {
              homeControllerImp.toggleDarkMode();
            },
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: isDarkMode ? Colors.yellow : Colors.grey[700],
            ),
            tooltip: 'Toggle theme',
          ),
        ],
      ),
    );
  }
}
