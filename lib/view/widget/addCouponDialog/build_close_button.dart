import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildCloseButton extends StatelessWidget {
  final bool isDarkMode ;
  const BuildCloseButton({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: isDarkMode
                ? Colors.white.withValues(alpha: 0.1)
                : AppColor.coldOrange2.withValues(alpha: 0.3),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.close_rounded,
            color: isDarkMode ? AppColor.grey.withValues(alpha: 0.8) : AppColor.darkGray,
            size: 22,
          ),
        ),
      ),
    );
  }
}
