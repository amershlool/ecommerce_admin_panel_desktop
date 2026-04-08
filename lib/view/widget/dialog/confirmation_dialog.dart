import 'package:adminluxeaura/core/constant/dialog/dialog_colors.dart';
import 'package:adminluxeaura/core/constant/dialog/dialog_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:adminluxeaura/core/constant/color.dart';

class ConfirmationDialog extends StatelessWidget {
  final String title;
  final String message;
  final DialogType type;
  final String confirmButtonText;
  final String? cancelButtonText;
  final VoidCallback onConfirm;
  final VoidCallback? onCancel;
  final bool isDarkMode;
  final bool showIcon;
  final bool isDestructive;
  final Widget? customContent;
  final double? width;
  final double? height;

  const ConfirmationDialog({
    Key? key,
    required this.title,
    required this.message,
    required this.type,
    required this.confirmButtonText,
    this.cancelButtonText,
    required this.onConfirm,
    this.onCancel,
    required this.isDarkMode,
    this.showIcon = true,
    this.isDestructive = false,
    this.customContent,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dialogColor = DialogColors.primaryColors[type] ?? AppColor.primaryColor;
    final lightColor = DialogColors.lightColors[type] ?? Color(0xFFE3F2FD);
    final icon = DialogIcons.icons[type] ?? Icons.info_rounded;
    final iconColor = DialogIcons.iconColors[type] ?? AppColor.primaryColor;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.all(20),
      child: Container(
        width: width ?? 450,
        height: 450,
        constraints: BoxConstraints(
          maxWidth: 500,
          minHeight: 250,
        ),
        decoration: BoxDecoration(
          color: isDarkMode ? Color(0xFF1E1E2E) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 30,
              spreadRadius: 0,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Header with Icon
            if (showIcon)
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 30),
                decoration: BoxDecoration(
                  color: isDarkMode
                      ? dialogColor.withOpacity(0.1)
                      : lightColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: isDarkMode
                            ? dialogColor.withOpacity(0.2)
                            : Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: dialogColor.withOpacity(0.3),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Icon(
                        icon,
                        size: 36,
                        color: iconColor,
                      ),
                    ),
                    SizedBox(height: 15),
                  ],
                ),
              ),

            // Title and Message
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: isDarkMode ? Colors.white : AppColor.black,
                        height: 1.3,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 15),
                    if (customContent != null)
                      customContent!
                    else
                      Text(
                        message,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: isDarkMode ? Colors.white70 : AppColor.black.withOpacity(0.7),
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                  ],
                ),
              ),
            ),

            // Buttons Section
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDarkMode
                    ? Color(0xFF252538)
                    : Colors.grey[50],
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                border: Border(
                  top: BorderSide(
                    color: isDarkMode
                        ? Colors.white12
                        : Colors.grey[200]!,
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: cancelButtonText != null
                    ? MainAxisAlignment.spaceBetween
                    : MainAxisAlignment.center,
                children: [
                  // Cancel Button
                  if (cancelButtonText != null)
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: OutlinedButton(
                          onPressed: () {
                            onCancel?.call();
                            Get.back();
                          },
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                            side: BorderSide(
                              color: isDarkMode
                                  ? Colors.white24
                                  : Colors.grey[300]!,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            backgroundColor: isDarkMode
                                ? Colors.transparent
                                : Colors.white,
                          ),
                          child: Text(
                            cancelButtonText!,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isDarkMode
                                  ? Colors.white70
                                  : AppColor.black,
                            ),
                          ),
                        ),
                      ),
                    ),

                  // Confirm Button
                  Expanded(
                    child: Material(
                      borderRadius: BorderRadius.circular(12),
                      color: isDestructive && type == DialogType.delete
                          ? Colors.red
                          : dialogColor,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () {
                          onConfirm();
                          Get.back();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: isDestructive && type == DialogType.delete
                                ? LinearGradient(
                              colors: [Colors.red, Colors.red[800]!],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            )
                                : LinearGradient(
                              colors: [
                                dialogColor,
                                dialogColor.withOpacity(0.8),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: dialogColor.withOpacity(0.3),
                                blurRadius: 10,
                                spreadRadius: 2,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                type == DialogType.delete
                                    ? Icons.delete_forever_rounded
                                    : Icons.check_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                              SizedBox(width: 8),
                              Text(
                                confirmButtonText,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper methods for common use cases
  static Future<void> showDeleteDialog({
    required BuildContext context,
    required String itemName,
    required VoidCallback onDelete,
    required bool isDarkMode,
    String? customMessage,
  }) async {
    return Get.dialog(
      ConfirmationDialog(
        title: "حذف ${itemName}",
        message: customMessage ?? "هل أنت متأكد أنك تريد حذف ${itemName}؟ لا يمكن التراجع عن هذا الإجراء.",
        type: DialogType.delete,
        confirmButtonText: "حذف",
        cancelButtonText: "إلغاء",
        onConfirm: onDelete,
        isDarkMode: isDarkMode,
        isDestructive: true,
        customContent: Column(
          children: [
            Text(
              customMessage ?? "هل أنت متأكد أنك تريد حذف ${itemName}؟",
              style: TextStyle(
                fontSize: 16,
                color: isDarkMode ? Colors.white70 : AppColor.black.withOpacity(0.7),
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 15),
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: isDarkMode
                    ? Colors.red.withOpacity(0.1)
                    : Color(0xFFFFEBEE),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.red.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    color: Colors.red,
                    size: 24,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "لا يمكن التراجع عن هذا الإجراء",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.red,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      barrierDismissible: false,
    );
  }

  static Future<void> showWarningDialog({
    required BuildContext context,
    required String title,
    required String message,
    required VoidCallback onConfirm,
    required bool isDarkMode,
    String confirmText = "متابعة",
    String? cancelText,
  }) async {
    return Get.dialog(
      ConfirmationDialog(
        title: title,
        message: message,
        type: DialogType.warning,
        confirmButtonText: confirmText,
        cancelButtonText: cancelText,
        onConfirm: onConfirm,
        isDarkMode: isDarkMode,
      ),
      barrierDismissible: true,
    );
  }

  static Future<void> showSuccessDialog({
    required BuildContext context,
    required String title,
    required String message,
    required VoidCallback onConfirm,
    required bool isDarkMode,
    String confirmText = "تم",
    bool autoClose = false,
    int autoCloseDuration = 3,
  }) async {
    final dialog = ConfirmationDialog(
      title: title,
      message: message,
      type: DialogType.success,
      confirmButtonText: confirmText,
      onConfirm: onConfirm,
      isDarkMode: isDarkMode,
    );

    await Get.dialog(
      dialog,
      barrierDismissible: false,
    );

    if (autoClose) {
      Future.delayed(Duration(seconds: autoCloseDuration), () {
        if (Get.isDialogOpen ?? false) {
          Get.back();
          onConfirm();
        }
      });
    }
  }
}