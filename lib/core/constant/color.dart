import 'package:flutter/material.dart';

class AppColor {
  static const Color primaryColor =  Color(0xFF7C3AED);
  static const Color secondaryColor =  Color(0xFF10B981);
  static const Color accentColor =  Color(0xFFF59E0B);
  static const Color dangerColor =  Color(0xFFEF4444);
  static const Color grey = Color(0xff808080);
  static const Color darkGray = Color(0xff505050);
  static const Color hotRed = Color(0xFFCC0000);
  static const Color hotRed2 = Color(0xFF990000);
  static const Color coldOrange = Color(0xFFFFCCCC);
  static const Color coldOrange2 = Color(0xFFF3B9A8);
  static const Color black = Color(0xff000000);
  static const Color background = Color(0xffF8F9FD);
  static const Color background2 =Color(0xFFFFF8F3);
  static const Color notifications =  Colors.pinkAccent;
  static const BoxDecoration boxDecoration = BoxDecoration(
    gradient: LinearGradient(
      colors: [
        AppColor.hotRed,
        AppColor.grey,
      ],
      begin: Alignment.bottomCenter,
      end: Alignment.topCenter,
    ),
  );

  static LinearGradient headerGradient({required bool isDarkMode}) {
    return LinearGradient(
      colors: isDarkMode
          ? [
        primaryColor.withValues(alpha: 0.3),
        primaryColor.withValues(alpha:0.1),
      ]
          : [
        hotRed2.withValues(alpha:0.05),
        coldOrange2.withValues(alpha:0.05),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }
 static LinearGradient get couponGradient => LinearGradient(
    colors: [
      AppColor.primaryColor.withOpacity(0.8),
      AppColor.secondaryColor.withOpacity(0.6),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );



}