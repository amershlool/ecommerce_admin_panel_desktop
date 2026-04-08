import 'dart:io';

import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildLeftSideSupItemDialog extends StatelessWidget {
  final File image;

  const BuildLeftSideSupItemDialog({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return                     SizedBox(
      width: 300,
      child: Container(
        width: 300,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColor.darkGray.withValues(alpha: 0.1),
              blurRadius: 15,
              spreadRadius: 2,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.file(
           image,
            fit: BoxFit.cover,
            height: 500,

          ),
        ),
      ),
    )
    ;
  }
}
