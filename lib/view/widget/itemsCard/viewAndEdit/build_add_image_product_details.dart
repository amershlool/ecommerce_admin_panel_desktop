import 'package:adminluxeaura/controller/product_details_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildAddImageProductDetails extends StatelessWidget {
  final bool isEditing ;
  final void Function()? onTapAddImage ;
  const BuildAddImageProductDetails({super.key, required this.isEditing, this.onTapAddImage});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isEditing ? onTapAddImage : null,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: AppColor.primaryColor,
            style: BorderStyle.solid,
            width: 2,
          ),
          color: AppColor.primaryColor.withValues(alpha: 0.05),
        ),
        child: InkWell(
          onTap: (){
            ProductDetailsControllerImp productDetailsControllerImp = Get.find();
            productDetailsControllerImp.pickImage();
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.add_photo_alternate,
                size: 32,
                color: AppColor.primaryColor,
              ),
              const SizedBox(height: 8),
              Text(
                'إضافة صورة',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColor.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
