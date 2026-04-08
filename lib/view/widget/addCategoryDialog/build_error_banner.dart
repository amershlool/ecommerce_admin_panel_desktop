import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildErrorBanner extends StatelessWidget {
   final String imageError;
   final  void Function()? onPressed ;
  const BuildErrorBanner({super.key, required this.imageError, required this.onPressed, });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColor.dangerColor.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColor.dangerColor.withOpacity(0.3),
          width: 1,
        ),
        gradient: LinearGradient(
          colors: [
            AppColor.dangerColor.withOpacity(0.05),
            AppColor.hotRed2.withOpacity(0.02),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColor.dangerColor,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.error_outline_rounded,
              color: Colors.white,
              size: 22,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'تنبيه',
                  style: TextStyle(
                    color: AppColor.dangerColor,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  imageError,
                  style: TextStyle(
                    color: AppColor.dangerColor.withOpacity(0.9),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.close_rounded, size: 20),
            color: AppColor.dangerColor.withOpacity(0.7),
            onPressed:onPressed ),

        ],
      ),
    );
  }
}
