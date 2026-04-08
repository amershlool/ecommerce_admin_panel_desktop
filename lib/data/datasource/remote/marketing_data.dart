import 'dart:io';
import 'package:adminluxeaura/core/class/crud.dart';
import 'package:adminluxeaura/linkapi.dart';

class MarketingData {
  Crud crud;

  MarketingData(this.crud);

  // عرض جميع الإعلانات
  viewMarketingData() async {
    var response = await crud.postData(AppLink.viewMarketing, {});
    return response.fold((l) => l, (r) => r);
  }

  // إضافة إعلان جديد
  addMarketingData(Map<String, dynamic> data) async {
    var response = await crud.postData(AppLink.addMarketing, data);
    return response.fold((l) => l, (r) => r);
  }

  // حذف إعلان
  removeMarketingData(String advertisementId) async {
    var response = await crud.postData(AppLink.removeMarketing, {
      "advertisementId": advertisementId
    });
    return response.fold((l) => l, (r) => r);
  }

  // رفع صورة إعلان - تعديل لتتوافق مع postDataWithFile
  uploadImage(String advertisementId, File file) async {
    try {
      print("📤 Starting image upload for advertisement ID: $advertisementId");
      print("📁 File path: ${file.path}");
      print("📁 File exists: ${await file.exists()}");

      var response = await crud.postDataWithFile(
        AppLink.uploadMarketingImage,
        {
          "advertisement_id": advertisementId,
        },
        [file.path],
        "advertisement_image", // اسم الحقل للصورة
      );

      return response.fold((l) => l, (r) => r);
    } catch (e) {
      print("❌ Error in uploadImage: $e");
      return {"status": "failure", "message": e.toString()};
    }
  }

  // حذف صورة إعلان
  deleteImage(String imageName) async {
    var response = await crud.postData(AppLink.deleteMarketingImage, {
      "image_name": imageName,
    });
    return response.fold((l) => l, (r) => r);
  }

  // دالة مساعدة لإضافة إعلان مع صورة
  addMarketingWithImage(Map<String, String> data, File imageFile) async {
    try {
      // أولاً: إضافة الإعلان بدون صورة للحصول على ID
      var addResponse = await addMarketingData(data);

      if (addResponse['status'] == "success" && addResponse['inserted_id'] != null) {
        String advertisementId = addResponse['inserted_id'].toString();

        // ثانياً: رفع الصورة
        var uploadResponse = await uploadImage(advertisementId, imageFile);

        if (uploadResponse['status'] == "success") {
          // ثالثاً: تحديث اسم الصورة في الإعلان
          String imageName = uploadResponse['image_name'];
          var updateResponse = await updateMarketingImage(advertisementId, imageName);

          return updateResponse;
        } else {
          return uploadResponse;
        }
      }
      return addResponse;
    } catch (e) {
      print("❌ Error in addMarketingWithImage: $e");
      return {"status": "failure", "message": e.toString()};
    }
  }

  // تحديث اسم الصورة في الإعلان
  updateMarketingImage(String advertisementId, String imageName) async {
    var response = await crud.postData(AppLink.updateMarketingImage, {
      "advertisement_id": advertisementId,
      "advertisements_image": imageName,
    });
    return response.fold((l) => l, (r) => r);
  }
}