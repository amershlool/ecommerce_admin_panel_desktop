import 'dart:convert';
import 'dart:io';

import 'package:adminluxeaura/core/class/crud.dart';
import 'package:adminluxeaura/core/class/statusRequest.dart';
import 'package:adminluxeaura/linkapi.dart';
import 'package:dartz/dartz.dart';

class ItemData {
  Crud crud;

  ItemData(this.crud);
  //----------------Item
  viewItemData() async {
    var response = await crud.postData(AppLink.viewItem, {});
    return response.fold((l) => l, (r) => r);
  }
  //----------------Remove
  removeItemData(String itemId) async {
    var response = await crud.postData(AppLink.removeItem, {
      "itemId" : itemId
    });
    return response.fold((l) => l, (r) => r);
  }

  //----------------Size
  getItemSizes()async{
    var response = await crud.postData(AppLink.itemSizes, {});
    return response.fold((l) => l, (r) => r);

  }
  addSizes(String sizeName)async{
    var response = await crud.postData(AppLink.itemSizesAdd, {
      "size_name" : sizeName
    });
    return response.fold((l) => l, (r) => r);

  }
  deleteSizes(int sizeId)async{
    var response = await crud.postData(AppLink.itemSizesDelete, {
      "size_id":sizeId
    });
    return response.fold((l) => l, (r) => r);

  }
  //----------------Color
  getItemColors()async{
    var response = await crud.postData(AppLink.itemColors, {});
    return response.fold((l) => l, (r) => r);

  }
  addColors(String colorName , String colorHex)async{
    var response = await crud.postData(AppLink.itemColorsAdd, {
      "color_name" : colorName,
      "color_hex": colorHex
    });
    return response.fold((l) => l, (r) => r);

  }
  deleteColors(int colorId)async{
    var response = await crud.postData(AppLink.itemColorsDelete, {
      "color_id" : colorId
    });
    return response.fold((l) => l, (r) => r);

  }

  //----------------Image
  uploadImage(String itemId, List<String> filePaths) async {
    Map<String, String> fields = {"item_id": itemId.toString()};
    var response = await crud.postDataWithFile(
      AppLink.uploadImage,
      fields,
      filePaths,
      "images[]",
    );
    return response.fold((l) => l, (r) => r);
  }

  deleteImage(String imageName) async {
    var response = await crud.postData(AppLink.deleteImage, {
      "image_name": imageName,
    });
    return response.fold((l) => l, (r) => r);
  }

  switchMainImage(String itemId, File imageFile) async {
    Map<String, String> fields = {"item_id": itemId};
    List<String> files = [imageFile.path];
    var response = await crud.postDataWithFile(
      AppLink.switchMainImage,
      fields,
      files,
      "main_image",
    );

    return response.fold((l) => l, (r) => r);
  }
  // ----------------Update
  updateProduct(Map<String, dynamic> data) async {
    // التأكد من أن البيانات تحتوي على التسميات الصحيحة
    final formattedData = Map<String, dynamic>.from(data);

    // التأكد من تنسيق الألوان بشكل صحيح
    if (formattedData.containsKey('items_color_code')) {
      String colorCode = formattedData['items_color_code'].toString();
      colorCode = colorCode.replaceAll('0x', '#');
      if (!colorCode.startsWith('#') && colorCode.isNotEmpty) {
        colorCode = '#$colorCode';
      }
      formattedData['items_color_code'] = colorCode;
    }

    var response = await crud.postData(AppLink.updateItem, formattedData);
    return response.fold((l) => l, (r) => r);
  }
  Future<Either<StatusRequest, Map>> addProductWithImages({
    required String categoryId,
    required String brand,
    required String nameAr,
    required String nameEn,
    required String descAr,
    required String descEn,
    required String stock,
    required String price,
    required String superPrice,
    required String countSuperPrice,
    required String discount,
    required String? isActive,
    required String? isNew,
    required String? isFeatured,
    required String? itemsColorName,
    required String? itemsColorCode,
    required String? itemsSizeName,
    required String mainImagePath,
    required List<String> additionalImagesPaths,
    required List<Map<String, dynamic>> additionalImagesData,
  }) async {
    print("🎬 Starting addProductWithImages");
    print("📊 Additional images count: ${additionalImagesPaths.length}");
    print("📊 Additional images data count: ${additionalImagesData.length}");

    // 1- تحويل بيانات الصور الفرعية إلى JSON
    String imagesJson = jsonEncode(additionalImagesData);
    print("📝 Images JSON data: $imagesJson");

    // 2- إعداد البيانات النصية
    Map<String, String> fields = {
      "category_id": categoryId,
      "brand": brand,
      "name_ar": nameAr,
      "name_en": nameEn,
      "desc_ar": descAr,
      "desc_en": descEn,
      "stock": stock,
      "price": price,
      "super_price": superPrice,
      "count_super_price": countSuperPrice,
      "discount": discount,
      "is_active": isActive ?? "1",
      "is_new": isNew ?? "0",
      "is_featured": isFeatured ?? "0",
      "items_color_name": itemsColorName ?? "",
      "items_color_code": itemsColorCode ?? "",
      "items_size_name": itemsSizeName ?? "",
    };

    // 3- إعداد الملفات بالشكل الصحيح
    Map<String, List<String>> imageFiles = {
      "main_image": [mainImagePath],
      // 🔴 FIXED: إرسال جميع الصور الإضافية في قائمة واحدة
      // لتعامل دالة Crud معها بشكل صحيح
      "additional_images": additionalImagesPaths,
    };

    // 4- إرسال الطلب
    print("🚀 Sending to server...");
    var response = await crud.postProductWithImages(
      AppLink.addItem,
      fields,
      imageFiles,
      "additional_images_data", // اسم حقل JSON في السيرفر
      imagesJson,
    );

    return response;
  }




}
