import 'package:adminluxeaura/data/datasource/remote/marketing_data.dart';
import 'package:adminluxeaura/data/model/marketing_model.dart';
import 'package:get/get.dart';
import 'dart:io';

abstract class MarketingController extends GetxController {
  viewMarketing();
  addMarketing(MarketingModel marketingModel, File? imageFile);
  removeMarketing(String advertisementId);
  uploadImage(File file);
  deleteImage(String imageName);
}

class MarketingControllerImp extends MarketingController {
  MarketingData marketingData = MarketingData(Get.find());
  List<MarketingModel> advertisements = [];
  bool isLoading = false;
  String? selectedImagePath;
  String? uploadedImageName;

  @override
  void onInit() {
    super.onInit();
    viewMarketing();
  }

  @override
  viewMarketing() async {
    isLoading = true;
    update();

    try {
      var response = await marketingData.viewMarketingData();
      if (response['status'] == "success") {
        advertisements.clear();
        List<dynamic> data = response['data'];
        advertisements.addAll(data.map((e) => MarketingModel.fromJson(e)).toList());
        print(advertisements);
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل في تحميل الإعلانات');
    } finally {
      isLoading = false;
      update();
    }
  }

  @override
  addMarketing(MarketingModel marketingModel, File? imageFile) async {
    isLoading = true;
    update();

    try {
      if (imageFile == null) {
        Get.snackbar('خطأ', 'يرجى اختيار صورة للإعلان');
        isLoading = false;
        update();
        return;
      }

      // تحويل AdvertisementModel إلى Map
      Map<String, String> data = {
        "advertisements_title_ar": marketingModel.marketingTitleAr,
        "advertisements_title_en": marketingModel.marketingTitleEn,
        "advertisements_subtitle_ar": marketingModel.marketingSubtitleAr,
        "advertisements_subtitle_en": marketingModel.marketingSubtitleEn,
        "advertisements_image": "temp_image.jpg", // اسم مؤقت سيتم تحديثه
      };

      // إضافة الإعلان مع الصورة
      var response = await marketingData.addMarketingWithImage(data, imageFile);

      if (response['status'] == "success") {
        // تحديث الـ ID إذا تم إنشاؤه
        if (response['inserted_id'] != null) {
          marketingModel.marketingId = int.parse(response['inserted_id'].toString());
        }

        // تحديث اسم الصورة إذا تم رفعها
        if (response['image_name'] != null) {
          marketingModel.marketingImage = response['image_name'];
        }

        advertisements.add(marketingModel);
        Get.snackbar('نجاح', 'تم إضافة الإعلان بنجاح');
        Get.back(); // إغلاق الديالوج بعد الإضافة الناجحة
      } else {
        Get.snackbar('خطأ', response['message'] ?? 'فشل في إضافة الإعلان');
      }
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ أثناء الإضافة: $e');
    } finally {
      isLoading = false;
      update();
    }
  }

  @override
  removeMarketing(String advertisementId) async {
    isLoading = true;
    update();

    try {
      var response = await marketingData.removeMarketingData(advertisementId);
      if (response['status'] == "success") {
        advertisements.removeWhere((ma) => ma.marketingId.toString() == advertisementId);
        Get.snackbar('نجاح', 'تم حذف الإعلان بنجاح');
      } else {
        Get.snackbar('خطأ', 'فشل في حذف الإعلان');
      }
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ أثناء الحذف');
    } finally {
      isLoading = false;
      update();
    }
  }

  @override
  uploadImage(File file) async {
    isLoading = true;
    update();

    try {
      var response = await marketingData.uploadImage("temp", file);
      if (response['status'] == "success") {
        uploadedImageName = response['image_name'];
        selectedImagePath = null;
        Get.snackbar('نجاح', 'تم رفع الصورة بنجاح');
      } else {
        Get.snackbar('خطأ', response['message'] ?? 'فشل في رفع الصورة');
      }
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ أثناء رفع الصورة: $e');
    } finally {
      isLoading = false;
      update();
    }
  }

  @override
  deleteImage(String imageName) async {
    try {
      var response = await marketingData.deleteImage(imageName);
      if (response['status'] == "success") {
        Get.snackbar('نجاح', 'تم حذف الصورة بنجاح');
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل في حذف الصورة');
    }
  }

  void setSelectedImage(String? path) {
    selectedImagePath = path;
    update();
  }

  void clearImage() {
    selectedImagePath = null;
    uploadedImageName = null;
    update();
  }
}