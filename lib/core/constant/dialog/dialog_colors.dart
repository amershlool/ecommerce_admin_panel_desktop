import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class DialogColors {
  static Map<DialogType, Color> primaryColors = {
    DialogType.delete: Colors.red,
    DialogType.warning: Colors.orange,
    DialogType.success: Colors.green,
    DialogType.info: AppColor.primaryColor,
  };

  static Map<DialogType, Color> lightColors = {
    DialogType.delete: Color(0xFFFFEBEE),
    DialogType.warning: Color(0xFFFFF3E0),
    DialogType.success: Color(0xFFE8F5E9),
    DialogType.info: Color(0xFFE3F2FD),
  };
}

enum DialogType {
  delete,
  warning,
  success,
  info,
}