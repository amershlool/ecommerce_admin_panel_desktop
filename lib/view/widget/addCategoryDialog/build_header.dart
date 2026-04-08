import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildHeader extends StatelessWidget {
  final bool isDarkMode;

  const BuildHeader({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 28, vertical: 24),
      decoration: BoxDecoration(
        gradient: AppColor.headerGradient(isDarkMode: isDarkMode),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        border: Border(
          bottom: BorderSide(
            color: AppColor.primaryColor.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColor.primaryColor, AppColor.secondaryColor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColor.primaryColor.withValues(alpha: 0.4),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Icon(Icons.category_outlined, color: Colors.white, size: 28),
          ),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'إضافة قسم جديد',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: isDarkMode ? Colors.white : AppColor.black,
                    letterSpacing: -0.8,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'أنشئ قسماً جديداً لتنظيم منتجات المتجر بشكل أفضل',
                  style: TextStyle(
                    fontSize: 14,
                    color: isDarkMode
                        ? AppColor.grey.withValues(alpha: 0.8)
                        : AppColor.darkGray,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isDarkMode
                      ? Colors.white.withOpacity(0.1)
                      : AppColor.coldOrange2.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.close_rounded,
                  color: isDarkMode
                      ? AppColor.grey.withOpacity(0.8)
                      : AppColor.darkGray,
                  size: 22,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
