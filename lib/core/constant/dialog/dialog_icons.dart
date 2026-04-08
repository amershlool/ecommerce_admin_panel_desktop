import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/core/constant/dialog/dialog_colors.dart';
import 'package:flutter/material.dart';

class DialogIcons {
  static Map<DialogType, IconData> icons = {
    DialogType.delete: Icons.delete_forever_rounded,
    DialogType.warning: Icons.warning_amber_rounded,
    DialogType.success: Icons.check_circle_rounded,
    DialogType.info: Icons.info_rounded,
  };

  static Map<DialogType, Color> iconColors = {
    DialogType.delete: Colors.red,
    DialogType.warning: Colors.orange,
    DialogType.success: Colors.green,
    DialogType.info: AppColor.primaryColor,
  };
}