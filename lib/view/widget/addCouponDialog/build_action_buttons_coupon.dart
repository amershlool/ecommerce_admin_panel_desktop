import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildActionButtonsCoupon extends StatelessWidget {
  final bool isLoading;
final bool isDarkMode ;
  final void Function()? onPressedSave;

  const BuildActionButtonsCoupon({
    super.key,
    required this.isLoading,
    required this.onPressedSave, required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (isLoading) ...[
          LinearProgressIndicator(
            backgroundColor: AppColor.primaryColor.withValues(alpha: 0.1),
            valueColor: AlwaysStoppedAnimation<Color>(AppColor.primaryColor),
            minHeight: 3,
          ),
          SizedBox(height: 20),
        ],
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: isLoading ? null : onPressedSave,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  backgroundColor: AppColor.primaryColor,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shadowColor: Colors.transparent,
                  disabledBackgroundColor: AppColor.primaryColor.withValues(
                    alpha: 0.5,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: isLoading
                      ? [
                          SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              valueColor: AlwaysStoppedAnimation(Colors.white),
                            ),
                          ),
                          SizedBox(width: 12),
                          Text(
                            'جاري الإنشاء...',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.3,
                            ),
                          ),
                        ]
                      : [
                          Icon(Icons.add_chart_rounded, size: 24),
                          SizedBox(width: 12),
                          Text(
                            'إنشاء الكوبون',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.3,
                            ),
                          ),
                        ],
                ),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: OutlinedButton(
                onPressed: isLoading ? null : () => Get.back(),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  side: BorderSide(
                    color: AppColor.grey.withValues(alpha: 0.4),
                    width: 1.5,
                  ),
                  backgroundColor: Colors.transparent,
                  foregroundColor: isDarkMode ? Colors.white : AppColor.black,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.close_rounded, size: 22),
                    SizedBox(width: 10),
                    Text(
                      'إلغاء',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
