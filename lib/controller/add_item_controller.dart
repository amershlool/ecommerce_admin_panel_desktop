import 'dart:io';
import 'package:adminluxeaura/controller/item_controller.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/addDetailsSupItem/build_add_details_sup_Item_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:adminluxeaura/data/datasource/remote/item_data.dart';
import 'package:adminluxeaura/data/model/item_colors_model.dart';
import 'package:adminluxeaura/data/model/item_sizes_model.dart';

abstract class AddItemController extends GetxController {}

class AddItemControllerImp extends AddItemController
    with GetTickerProviderStateMixin {
  // ========== TAB CONTROLLERS ==========
  late TabController tabControllerFirst;
  late TabController tabControllerSecond;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // ========== TEXT CONTROLLERS ==========
  TextEditingController mainItemNameArController = TextEditingController();
  TextEditingController mainItemNameEnController = TextEditingController();
  TextEditingController mainItemDescArController = TextEditingController();
  TextEditingController mainItemDescEnController = TextEditingController();
  TextEditingController mainItemPriceController = TextEditingController();
  TextEditingController mainItemSuperPriceController = TextEditingController();
  TextEditingController mainItemCountSuperPriceController =
      TextEditingController();
  TextEditingController mainItemDiscountController = TextEditingController();
  TextEditingController mainItemStockController = TextEditingController();
  TextEditingController mainItemBrandController = TextEditingController();
  TextEditingController mainItemColorNameController = TextEditingController();
  TextEditingController mainItemColorHexController = TextEditingController();
  TextEditingController mainItemSizeNameController = TextEditingController();
  TextEditingController mainItemCustomFeatureController =
      TextEditingController();

  // 🔴 NEW: إضافة كونترولر لقسم الماركة
  TextEditingController mainItemCategoryController = TextEditingController();

  // ========== DATA VARIABLES ==========
  int? selectedCategoryId;
  bool isActive = true;
  bool isNewProduct = true;
  bool isFeatured = false;

  File? mainImage;
  List<File> additionalImages = [];
  List<Map<String, dynamic>> additionalImagesData = [];

  final Map<String, bool> productFeatures = {};

  // 🔴 MODIFIED: لتخزين لون واحد فقط
  ItemColorsModel? selectedColor;

  // 🔴 MODIFIED: لتخزين مقاس واحد فقط
  ItemSizesModel? selectedSize;

  // ========== DYNAMIC DATA FROM API ==========
  List<ItemColorsModel> availableColorsList = [];
  List<ItemSizesModel> availableSizesList = [];

  // ========== STATE VARIABLES ==========
  bool isLoading = false;
  bool isLoadingColors = false;
  bool isLoadingSizes = false;
  bool isAddingColor = false;
  bool isAddingSize = false;
  bool isDeletingColor = false;
  bool isDeletingSize = false;

  String? errorMessage;
  String? colorsError;
  String? sizesError;

  ItemData itemData = ItemData(Get.find());

  @override
  void onInit() {
    super.onInit();

    // تهيئة Tab Controllers
    tabControllerFirst = TabController(length: 4, vsync: this);
    tabControllerSecond = TabController(length: 2, vsync: this);

    _initializeFeatures();
    _initializeColorsAndSizes();
    update();
  }

  /// ========== INITIALIZATION METHODS ==========

  /// تهيئة قائمة الميزات الافتراضية للمنتج
  void _initializeFeatures() {
    productFeatures.addAll({
      'مواصفات تقنية': false,
      'مقاوم للماء': false,
      'ضمان دولي': false,
      'شحن مجاني': false,
      'إرجاع مجاني': false,
      'تثبيت مجاني': false,
      'توصيل سريع': false,
      'دعم فني': false,
      'صيانة منزلية': false,
      'تحديثات مجانية': false,
      'تطبيق مرافق': false,
      'ملحقات مجانية': false,
      'بطارية طويلة': false,
      'شاشة لمس': false,
      'كاميرا مدمجة': false,
      'مقاوم للصدمات': false,
      'عمر افتراضي طويل': false,
      'موفر للطاقة': false,
      'صديق للبيئة': false,
      'تصميم عصري': false,
      'خفة الوزن': false,
      'سهولة الاستخدام': false,
      'ألوان متعددة': false,
      'تخصيص اللون': false,
      'تخصيص الحجم': false,
      'مقاسات مختلفة': false,
      'تنوع في التصاميم': false,
      'مطابقة للمواصفات': false,
      'شهادة الجودة': false,
      'صنع محلي': false,
      'مستورد': false,
      'ماركة عالمية': false,
    });
  }

  /// تهيئة الألوان والمقاسات من API
  void _initializeColorsAndSizes() {
    print("🎨📏 بدء تهيئة الألوان والمقاسات من API...");
    fetchColorsFromAPI();
    fetchSizesFromAPI();
  }

  /// ========== BRAND CATEGORY MANAGEMENT ==========
  /// 🔴 NEW: دالة لتعيين رقم قسم الماركة
  void setCategory(int? id) {
    selectedCategoryId = id;
    print("$selectedCategoryId");
    update();
  }

  /// ========== COLORS MANAGEMENT FROM API ==========

  /// جلب قائمة الألوان من API
  Future<void> fetchColorsFromAPI() async {
    print("🎨 جلب الألوان من API...");

    isLoadingColors = true;
    colorsError = null;
    update();

    try {
      var response = await itemData.getItemColors();

      if (response['status'] == "success") {
        List<dynamic> listDataColorsResponse = response['data'];
        availableColorsList.clear();
        availableColorsList.addAll(
          listDataColorsResponse.map((e) => ItemColorsModel.fromJson(e)),
        );
        update();
      } else {
        colorsError = "فشل تحميل الألوان: ${response['message']}";
      }
    } catch (e) {
      print("❌ خطأ في fetchColorsFromAPI: $e");
      colorsError = "حدث خطأ أثناء جلب الألوان";
    } finally {
      isLoadingColors = false;
      update();
    }
  }

  /// إضافة لون جديد إلى API
  Future<void> addNewColorViaAPI(String name, String hex) async {
    print("🎨 محاولة إضافة لون جديد عبر API: $name - $hex");

    if (name.isEmpty || hex.isEmpty) {
      Get.snackbar('❌ خطأ', 'يرجى إدخال اسم اللون وكود اللون');
      return;
    }

    isAddingColor = true;
    update();

    try {
      var response = await itemData.addColors(name, hex);

      if (response['status'] == "success") {
        await fetchColorsFromAPI();
        mainItemColorNameController.clear();
        mainItemColorHexController.clear();
        Get.snackbar('✅ نجاح', 'تم إضافة اللون بنجاح');
      } else {
        Get.snackbar('❌ فشل', 'فشل إضافة اللون: ${response['message']}');
      }
    } catch (e) {
      print("❌ خطأ في addNewColorViaAPI: $e");
      Get.snackbar('❌ خطأ', 'حدث خطأ أثناء إضافة اللون');
    } finally {
      isAddingColor = false;
      update();
    }
  }

  /// حذف لون من API
  Future<void> deleteColorViaAPI(int colorId) async {
    print("🗑️ محاولة حذف لون: ID $colorId");

    final color = availableColorsList.firstWhere(
      (c) => c.colorId == colorId,
      orElse: () => ItemColorsModel(),
    );

    if (color.colorId == null) {
      Get.snackbar('❌ خطأ', 'اللون غير موجود');
      return;
    }

    bool confirm = await Get.defaultDialog(
      title: "⚠️ تأكيد الحذف",
      middleText: "هل أنت متأكد من حذف اللون '${color.colorName}'؟",
      textConfirm: "نعم، احذف",
      textCancel: "إلغاء",
      confirmTextColor: Colors.white,
      onConfirm: () => Get.back(result: true),
      onCancel: () => Get.back(result: false),
    );

    if (!confirm) return;

    isDeletingColor = true;
    update();

    try {
      var response = await itemData.deleteColors(colorId);

      if (response['status'] == "success") {
        availableColorsList.removeWhere((c) => c.colorId == colorId);
        if (selectedColor?.colorId == colorId) {
          selectedColor = null;
        }
        Get.snackbar('✅ نجاح', 'تم حذف اللون بنجاح');
      } else {
        Get.snackbar('❌ فشل', 'فشل حذف اللون: ${response['message']}');
      }
    } catch (e) {
      print("❌ خطأ في deleteColorViaAPI: $e");
      Get.snackbar('❌ خطأ', 'حدث خطأ أثناء حذف اللون');
    } finally {
      isDeletingColor = false;
      update();
    }
  }

  /// ========== SIZES MANAGEMENT FROM API ==========

  /// جلب قائمة المقاسات من API
  Future<void> fetchSizesFromAPI() async {
    print("📏 جلب المقاسات من API...");

    isLoadingSizes = true;
    sizesError = null;
    update();

    try {
      var response = await itemData.getItemSizes();

      if (response['status'] == "success") {
        List<dynamic> listDataSizesResponse = response['data'];
        availableSizesList.clear();
        availableSizesList.addAll(
          listDataSizesResponse.map((e) => ItemSizesModel.fromJson(e)),
        );
        print("✅ تم تحميل ${availableSizesList.length} مقاس");
      } else {
        sizesError = "فشل تحميل المقاسات: ${response['message']}";
      }
    } catch (e) {
      print("❌ خطأ في fetchSizesFromAPI: $e");
      sizesError = "حدث خطأ أثناء جلب المقاسات";
    } finally {
      isLoadingSizes = false;
      update();
    }
  }

  /// إضافة مقاس جديد إلى API
  Future<void> addNewSizeViaAPI(String name) async {
    print("📏 محاولة إضافة مقاس جديد: $name");

    if (name.isEmpty) {
      Get.snackbar('❌ خطأ', 'يرجى إدخال اسم المقاس');
      return;
    }

    isAddingSize = true;
    update();

    try {
      var response = await itemData.addSizes(name);

      if (response['status'] == "success") {
        await fetchSizesFromAPI();
        mainItemSizeNameController.clear();
        Get.snackbar('✅ نجاح', 'تم إضافة المقاس بنجاح');
      } else {
        Get.snackbar('❌ فشل', 'فشل إضافة المقاس: ${response['message']}');
      }
    } catch (e) {
      print("❌ خطأ في addNewSizeViaAPI: $e");
      Get.snackbar('❌ خطأ', 'حدث خطأ أثناء إضافة المقاس');
    } finally {
      isAddingSize = false;
      update();
    }
  }

  /// حذف مقاس من API
  Future<void> deleteSizeViaAPI(int sizeId) async {
    print("🗑️ محاولة حذف مقاس: ID $sizeId");

    final size = availableSizesList.firstWhere(
      (s) => s.sizeId == sizeId,
      orElse: () => ItemSizesModel(),
    );

    if (size.sizeId == null) {
      Get.snackbar('❌ خطأ', 'المقاس غير موجود');
      return;
    }

    bool confirm = await Get.defaultDialog(
      title: "⚠️ تأكيد الحذف",
      middleText: "هل أنت متأكد من حذف المقاس '${size.sizeName}'؟",
      textConfirm: "نعم، احذف",
      textCancel: "إلغاء",
      confirmTextColor: Colors.white,
      onConfirm: () => Get.back(result: true),
      onCancel: () => Get.back(result: false),
    );

    if (!confirm) return;

    isDeletingSize = true;
    update();

    try {
      var response = await itemData.deleteSizes(sizeId);

      if (response['status'] == "success") {
        availableSizesList.removeWhere((s) => s.sizeId == sizeId);
        if (selectedSize?.sizeId == sizeId) {
          selectedSize = null;
        }
        Get.snackbar('✅ نجاح', 'تم حذف المقاس بنجاح');
      } else {
        Get.snackbar('❌ فشل', 'فشل حذف المقاس: ${response['message']}');
      }
    } catch (e) {
      print("❌ خطأ في deleteSizeViaAPI: $e");
      Get.snackbar('❌ خطأ', 'حدث خطأ أثناء حذف المقاس');
    } finally {
      isDeletingSize = false;
      update();
    }
  }

  /// ========== DEBUGGING METHODS ==========

  /// طباعة بيانات الألوان المتاحة للتصحيح
  void debugAvailableColors() {
    print("🔍 === فحص بيانات الألوان المتاحة ===");
    print(
      "📊 عدد الألوان في availableColorsList: ${availableColorsList.length}",
    );

    if (availableColorsList.isEmpty) {
      print("❌ القائمة فارغة!");
    } else {
      for (int i = 0; i < availableColorsList.length; i++) {
        final color = availableColorsList[i];
        print(
          "🎨 [$i] ID: ${color.colorId}, Name: ${color.colorName}, Hex: ${color.colorHex}",
        );
      }
    }
    print("🔴 اللون المختار حاليًا: ${selectedColor?.colorName ?? 'لا يوجد'}");
    print("==================================");
  }

  /// طباعة بيانات المقاسات المتاحة للتصحيح
  void debugAvailableSizes() {
    print("🔍 === فحص بيانات المقاسات المتاحة ===");
    print(
      "📊 عدد المقاسات في availableSizesList: ${availableSizesList.length}",
    );

    if (availableSizesList.isEmpty) {
      print("❌ القائمة فارغة!");
    } else {
      for (int i = 0; i < availableSizesList.length; i++) {
        final size = availableSizesList[i];
        print("📏 [$i] ID: ${size.sizeId}, Name: ${size.sizeName}");
      }
    }
    print("🔴 المقاس المختار حاليًا: ${selectedSize?.sizeName ?? 'لا يوجد'}");
    print("==================================");
  }

  /// ========== COLOR & SIZE SELECTION MANAGEMENT ==========

  /// اختيار أو إلغاء اختيار لون واحد فقط
  void toggleColorSelection(int colorId) {
    final index = availableColorsList.indexWhere((c) => c.colorId == colorId);
    if (index != -1) {
      final color = availableColorsList[index];

      if (selectedColor?.colorId == colorId) {
        selectedColor = null;
        print("➖ تم إلغاء اختيار اللون: ${color.colorName}");
      } else {
        selectedColor = color;
        print("➕ تم اختيار اللون: ${color.colorName}");
      }

      update();

      Get.snackbar(
        selectedColor == null ? '➖ تم الإزالة' : '➕ تم الإضافة',
        selectedColor == null
            ? 'تم إلغاء اختيار اللون'
            : 'تم اختيار اللون: ${color.colorName}',
        backgroundColor: selectedColor == null ? Colors.orange : Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
      );
    }
  }

  /// اختيار أو إلغاء اختيار مقاس واحد فقط
  void toggleSizeSelection(int sizeId) {
    final index = availableSizesList.indexWhere((s) => s.sizeId == sizeId);
    if (index != -1) {
      final size = availableSizesList[index];

      if (selectedSize?.sizeId == sizeId) {
        selectedSize = null;
        print("➖ تم إلغاء اختيار المقاس: ${size.sizeName}");
      } else {
        selectedSize = size;
        print("➕ تم اختيار المقاس: ${size.sizeName}");
      }

      update();

      Get.snackbar(
        selectedSize == null ? '➖ تم الإزالة' : '➕ تم الإضافة',
        selectedSize == null
            ? 'تم إلغاء اختيار المقاس'
            : 'تم اختيار المقاس: ${size.sizeName}',
        backgroundColor: selectedSize == null ? Colors.orange : Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
      );
    }
  }

  /// التحقق مما إذا كان اللون محدداً
  bool isColorSelected(int colorId) {
    return selectedColor?.colorId == colorId;
  }

  /// التحقق مما إذا كان المقاس محدداً
  bool isSizeSelected(int sizeId) {
    return selectedSize?.sizeId == sizeId;
  }

  /// مسح جميع التحديدات (لون ومقاس)
  void clearAllSelections() {
    selectedColor = null;
    selectedSize = null;
    update();

    Get.snackbar(
      '🧹 تم التنظيف',
      'تم إزالة جميع التحديدات',
      backgroundColor: Colors.blue,
      colorText: Colors.white,
    );
  }

  /// حذف لون باستخدام الفهرس
  void deleteColorByIndex(int index) {
    if (index >= 0 && index < availableColorsList.length) {
      final colorId = availableColorsList[index].colorId;
      if (colorId != null) {
        deleteColorViaAPI(colorId);
      }
    }
  }

  /// حذف مقاس باستخدام الفهرس
  void deleteSizeByIndex(int index) {
    if (index >= 0 && index < availableSizesList.length) {
      final sizeId = availableSizesList[index].sizeId;
      if (sizeId != null) {
        deleteSizeViaAPI(sizeId);
      }
    }
  }

  /// ========== DATA MANAGEMENT ==========

  /// تعيين الصورة الرئيسية للمنتج
  void setMainImage(File image) {
    mainImage = image;
    update();
  }

  /// إضافة صور إضافية للمنتج
  void addAdditionalImages(List<File> images) {
    additionalImages.addAll(images);
    for (var i = 0; i < images.length; i++) {
      additionalImagesData.add(_createDefaultImageData());
    }
    update();
  }

  /// تبديل حالة الميزة
  void toggleFeature(String feature, bool value) {
    if (productFeatures.containsKey(feature)) {
      productFeatures[feature] = value;
      update();
    }
  }

  /// إنشاء بيانات افتراضية للصورة الإضافية
  Map<String, dynamic> _createDefaultImageData() {
    return {
      'image_name_ar': mainItemNameArController.text,
      'image_name_en': mainItemNameEnController.text,
      'image_description_ar': mainItemDescArController.text,
      'image_description_en': mainItemDescEnController.text,
      'image_price': double.tryParse(mainItemPriceController.text) ?? 0.0,
      'super_price': double.tryParse(mainItemSuperPriceController.text) ?? 0.0,
      'count_super_price': int.tryParse(mainItemCountSuperPriceController.text) ?? 0,
      'image_discount': int.tryParse(mainItemDiscountController.text) ?? 0,
      'image_count': int.tryParse(mainItemStockController.text) ?? 1,
      'image_color': selectedColor?.colorName ?? '',
      'image_size': selectedSize?.sizeName ?? '',
      'items_active': isActive ? 1 : 0,
      'isNew': isNewProduct ? 1 : 0,
    };
  }  /// ========== VALIDATION METHODS ==========

  /// التحقق من جميع الحقول الإجبارية
  bool _validateRequiredFields() {
    print("🔍 بدء التحقق من الحقول الإجبارية...");

    // 🔴 MODIFIED: التحقق من قسم الماركة بدلاً من القسم
    if (selectedCategoryId == null || selectedCategoryId == 0) {
      errorMessage = "يرجى اختيار قسم الماركة للمنتج";
      return false;
    }

    // العلامة التجارية
    if (mainItemBrandController.text.trim().isEmpty) {
      errorMessage = "يرجى إدخال العلامة التجارية";
      return false;
    }

    // الاسم العربي
    if (mainItemNameArController.text.trim().isEmpty) {
      errorMessage = "يرجى إدخال اسم المنتج بالعربي";
      return false;
    }

    // الاسم الإنجليزي
    if (mainItemNameEnController.text.trim().isEmpty) {
      errorMessage = "يرجى إدخال اسم المنتج بالإنجليزية";
      return false;
    }

    // السعر
    if (mainItemPriceController.text.trim().isEmpty) {
      errorMessage = "يرجى إدخال سعر المنتج";
      return false;
    }

    final price = double.tryParse(mainItemPriceController.text.trim());
    if (price == null || price <= 0) {
      errorMessage = "يرجى إدخال سعر صحيح للمنتج";
      return false;
    }

    // المخزون
    if (mainItemStockController.text.trim().isEmpty) {
      errorMessage = "يرجى إدخال كمية المخزون";
      return false;
    }

    final stock = int.tryParse(mainItemStockController.text.trim());
    if (stock == null || stock < 0) {
      errorMessage = "يرجى إدخال كمية مخزون صحيحة";
      return false;
    }

    // الصورة الرئيسية
    if (mainImage == null) {
      errorMessage = "يرجى إضافة صورة رئيسية للمنتج";
      return false;
    }

    // الخصم
    if (mainItemDiscountController.text.trim().isEmpty) {
      mainItemDiscountController.text = "0";
    }

    final discount = int.tryParse(mainItemDiscountController.text.trim()) ?? 0;
    if (discount < 0 || discount > 100) {
      errorMessage = "يرجى إدخال نسبة خصم صحيحة (0-100)";
      return false;
    }

    // التحقق من اختيار لون واحد فقط
    if (selectedColor == null) {
      errorMessage = "يرجى اختيار لون واحد للمنتج";
      return false;
    }

    // التحقق من اختيار مقاس واحد فقط
    if (selectedSize == null) {
      errorMessage = "يرجى اختيار مقاس واحد للمنتج";
      return false;
    }

    print("✅ جميع الحقول الإجبارية صحيحة");
    errorMessage = null;
    return true;
  }

  /// ========== IMAGES MANAGEMENT ==========

  /// إزالة صورة من القائمة
  void removeImage(int index) {
    if (index < additionalImages.length) {
      additionalImages.removeAt(index);

      if (index < additionalImagesData.length) {
        additionalImagesData.removeAt(index);
      }

      if (additionalImages.isEmpty) {
        mainImage = null;
      }

      update();
    }
  }

  /// تعيين أول صورة كصورة رئيسية
  void setFirstImageAsMain() {
    if (additionalImages.isNotEmpty && mainImage == null) {
      mainImage = additionalImages.first;
      update();
    }
  }

  /// فتح نافذة تفاصيل الصورة الإضافية
  void openImageDetailsDialog(int index, BuildContext context) {
    if (index < additionalImages.length) {
      Map<String, dynamic>? imageData;

      // التأكد من وجود بيانات للصورة
      if (index < additionalImagesData.length) {
        imageData = additionalImagesData[index];
        print("📸 فتح نافذة تعديل الصورة #$index بالبيانات: $imageData");
      } else {
        // إذا لم توجد بيانات، قم بإنشاء بيانات افتراضية
        imageData = _createDefaultImageData();
        additionalImagesData.add(imageData);
        print("📸 إنشاء بيانات افتراضية للصورة #$index: $imageData");
      }

      // الحصول على قائمة الألوان والمقاسات
      final availableColors = getAvailableColors();
      final availableSizes = getAvailableSizes();

      showDialog(
        context: context,
        builder: (context) => BuildAddDetailsSupItemDialog(
          image: additionalImages[index],
          initialData: imageData,
          availableColors: availableColors,
          availableSizes: availableSizes,
          onSave: (newData) {
            // تحديث البيانات باستخدام الدالة المعدلة
            updateImageDetails(index, newData);

            // رسالة نجاح
            Get.snackbar(
              '✅ تم الحفظ',
              'تم حفظ تفاصيل الصورة الفرعية بنجاح',
              backgroundColor: Colors.green,
              colorText: Colors.white,
              duration: Duration(seconds: 2),
            );
          },
        ),
      );
    }
  }
  /// ========== IMAGE DATA MANAGEMENT ==========

  /// تعيين لون للصورة الإضافية
  void setImageColor(int imageIndex, int colorId) {
    if (imageIndex < additionalImagesData.length) {
      additionalImagesData[imageIndex]['image_color'] = colorId.toString();
      update();
      print("تم تعيين اللون ID: $colorId للصورة #$imageIndex");
    }
  }

  /// تعيين مقاس للصورة الإضافية
  void setImageSize(int imageIndex, int sizeId) {
    if (imageIndex < additionalImagesData.length) {
      additionalImagesData[imageIndex]['image_size'] = sizeId.toString();
      update();
      print("تم تعيين المقاس ID: $sizeId للصورة #$imageIndex");
    }
  }

  /// الحصول على لون الصورة الإضافية
  String? getImageColor(int imageIndex) {
    if (imageIndex < additionalImagesData.length) {
      return additionalImagesData[imageIndex]['image_color']?.toString();
    }
    return null;
  }

  /// الحصول على مقاس الصورة الإضافية
  String? getImageSize(int imageIndex) {
    if (imageIndex < additionalImagesData.length) {
      return additionalImagesData[imageIndex]['image_size']?.toString();
    }
    return null;
  }

  /// تحديث تفاصيل الصورة الإضافية
  void updateImageDetails(int imageIndex, Map<String, dynamic> data) {
    if (imageIndex < additionalImagesData.length) {
      // طباعة البيانات القديمة للتصحيح
      print("📝 تحديث الصورة #$imageIndex");
      print("البيانات القديمة: ${additionalImagesData[imageIndex]}");
      print("البيانات الجديدة: $data");

      // تحديث البيانات مع الحفاظ على البيانات الموجودة وإضافة/تحديث البيانات الجديدة
      additionalImagesData[imageIndex] = {
        ...additionalImagesData[imageIndex],
        ...data,
      };

      // طباعة البيانات بعد التحديث
      print("البيانات بعد التحديث: ${additionalImagesData[imageIndex]}");

      // 🔴 مهم: تحديث UI
      update();

      // إظهار رسالة نجاح
      Get.snackbar(
        '✅ تم التحديث',
        'تم تحديث بيانات الصورة رقم ${imageIndex + 1} بنجاح',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
      );
    } else {
      print("⚠️ خطأ: المؤشر $imageIndex خارج نطاق القائمة (الطول: ${additionalImagesData.length})");
    }
  }
  /// تحديث بيانات الصورة الإضافية
  void updateAdditionalImageData(int index, Map<String, dynamic> data) {
    if (index < additionalImagesData.length) {
      additionalImagesData[index] = {...additionalImagesData[index], ...data};
      update();
    }
  }

  /// ========== HELPER METHODS ==========

  /// تحضير بيانات الصور الإضافية للإرسال
  List<Map<String, dynamic>> _prepareAdditionalImagesData() {
    return additionalImages.asMap().entries.map((entry) {
      int index = entry.key;

      Map<String, dynamic> customData = {};
      if (index < additionalImagesData.length) {
        customData = Map.from(additionalImagesData[index]);
      }

      return {
        'image_name_ar': _getValueOrDefault(
          customData['image_name_ar'],
          mainItemNameArController.text,
        ),
        'image_name_en': _getValueOrDefault(
          customData['image_name_en'],
          mainItemNameEnController.text,
        ),
        'image_description_ar': _getValueOrDefault(
          customData['image_description_ar'],
          mainItemDescArController.text,
        ),
        'image_description_en': _getValueOrDefault(
          customData['image_description_en'],
          mainItemDescEnController.text,
        ),
        'image_price': _parseDoubleOrFallback(
          customData['image_price'],
          mainItemPriceController.text,
        ),
        'super_price': _parseDoubleOrFallback(
          customData['super_price'],
          mainItemSuperPriceController.text,
          defaultValue: "0",
        ),
        'count_super_price': _parseIntOrFallback(
          customData['count_super_price'],
          mainItemCountSuperPriceController.text,
          defaultValue: "0",
        ),
        'image_discount': _parseIntOrFallback(
          customData['image_discount'],
          mainItemDiscountController.text,
          defaultValue: "0",
        ),
        'image_count': _parseIntOrFallback(
          customData['image_count'],
          mainItemStockController.text,
        ),
        'image_color': _getValueOrDefault(
          customData['image_color'],
          selectedColor?.colorName ?? '',
        ),
        'image_size': _getValueOrDefault(
          customData['image_size'],
          selectedSize?.sizeName ?? '',
        ),
        'items_active': _getBoolOrDefault(
          customData['items_active'],
          isActive,
        ),
        'isNew': _getBoolOrDefault(
          customData['isNew'],
          isNewProduct,
        ),
      };
    }).toList();
  }
  ///  دالة مساعدة للحصول على القيمة أو الافتراضي
  String _getValueOrDefault(
    dynamic value,
    String defaultValue, {
    bool isRequired = false,
  }) {
    if (value == null || value.toString().trim().isEmpty) {
      return defaultValue.trim();
    }

    final strValue = value.toString().trim();

    // إذا كانت القيمة مطلوبة وكانت فارغة، استخدم الافتراضي
    if (isRequired && strValue.isEmpty) {
      return defaultValue.trim();
    }

    return strValue;
  }

  /// 🔴 NEW: دالة لتحويل القيم المنطقية
  String _getBoolOrDefault(dynamic value, bool defaultValue) {
    if (value == null) {
      return defaultValue ? "1" : "0";
    }

    // إذا كانت سلسلة نصية
    if (value is String) {
      if (value == "1" || value.toLowerCase() == "true") return "1";
      if (value == "0" || value.toLowerCase() == "false") return "0";
      return defaultValue ? "1" : "0";
    }

    // إذا كانت رقمية
    if (value is int || value is double) {
      return value == 1 ? "1" : "0";
    }

    // إذا كانت منطقية
    if (value is bool) {
      return value ? "1" : "0";
    }

    return defaultValue ? "1" : "0";
  }

  /// 🔴 MODIFIED: تحسين دالة تحويل double
  dynamic _parseDoubleOrFallback(
    dynamic value,
    String fallback, {
    String defaultValue = "0",
  }) {
    if (value == null || value.toString().trim().isEmpty) {
      return double.tryParse(fallback.trim()) ??
          double.tryParse(defaultValue) ??
          0.0;
    }

    final strValue = value.toString().trim();
    if (strValue.isEmpty) {
      return double.tryParse(defaultValue) ?? 0.0;
    }

    return double.tryParse(strValue) ?? double.tryParse(defaultValue) ?? 0.0;
  }

  /// 🔴 MODIFIED: تحسين دالة تحويل int
  dynamic _parseIntOrFallback(
    dynamic value,
    String fallback, {
    String defaultValue = "0",
  }) {
    if (value == null || value.toString().trim().isEmpty) {
      return int.tryParse(fallback.trim()) ?? int.tryParse(defaultValue) ?? 0;
    }

    final strValue = value.toString().trim();
    if (strValue.isEmpty) {
      return int.tryParse(defaultValue) ?? 0;
    }

    return int.tryParse(strValue) ?? int.tryParse(defaultValue) ?? 0;
  }

  /// ========== PRODUCT SAVE METHODS ==========

  /// حفظ المنتج
  void saveProduct(BuildContext context) {
    print("💾 بدء عملية حفظ المنتج...");

    if (!(formKey.currentState?.validate() ?? false)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يرجى ملء جميع الحقول المطلوبة بشكل صحيح'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (!_validateRequiredFields()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage!), backgroundColor: Colors.red),
      );
      return;
    }

    _showConfirmationDialog();
  }

  /// عرض نافذة تأكيد حفظ المنتج
  void _showConfirmationDialog() {
    String message =
        "هل أنت متأكد من إضافة المنتج مع:\n"
        "📝 معلومات المنتج الأساسية\n"
        "🖼️ صورة رئيسية\n";

    if (additionalImages.isNotEmpty) {
      message += "📸 ${additionalImages.length} صورة فرعية\n";
    }

    if (selectedColor != null) {
      message += "🎨 لون: ${selectedColor!.colorName}\n";
    }

    if (selectedSize != null) {
      message += "📏 مقاس: ${selectedSize!.sizeName}\n";
    }

    final activeFeatures = productFeatures.values.where((v) => v).length;
    if (activeFeatures > 0) {
      message += "✅ $activeFeatures ميزة";
    }

    Get.defaultDialog(
      title: "⚠️ تأكيد الإضافة",
      middleText: message,
      textConfirm: "نعم، أضف المنتج",
      textCancel: "الرجوع",
      confirmTextColor: Colors.white,
      onConfirm: () async {
        Get.back();
        await submitProduct();
      },
    );
  }

  /// إرسال المنتج إلى السيرفر
  Future<void> submitProduct() async {
    print("🚀 بدء إرسال المنتج...");

    if (!_validateRequiredFields()) {
      Get.snackbar(
        'خطأ',
        errorMessage!,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
      return;
    }

    isLoading = true;
    update();

    try {
      print("🔍 تجهيز البيانات الرئيسية...");

      String colorName = selectedColor?.colorName ?? '';
      String colorHex = selectedColor?.colorHex ?? '#000000';
      String sizeName = selectedSize?.sizeName ?? '';

      Map<String, dynamic> mainProductData = {
        // 🔴 MODIFIED: استخدام selectedBrandCategoryId بدلاً من category_id
        'category_id': selectedCategoryId.toString(),
        'brand': mainItemBrandController.text.trim(),
        'name_ar': mainItemNameArController.text.trim(),
        'name_en': mainItemNameEnController.text.trim(),
        'stock': mainItemStockController.text.trim(),
        'price': mainItemPriceController.text.trim(),
        'is_active': isActive ? '1' : '0',
        'desc_ar': mainItemDescArController.text.trim(),
        'desc_en': mainItemDescEnController.text.trim(),
        'super_price': mainItemSuperPriceController.text.isEmpty
            ? '0'
            : mainItemSuperPriceController.text.trim(),
        'count_super_price': mainItemCountSuperPriceController.text.isEmpty
            ? '0'
            : mainItemCountSuperPriceController.text.trim(),
        'discount': mainItemDiscountController.text.isEmpty
            ? '0'
            : mainItemDiscountController.text.trim(),
        'is_new': isNewProduct ? '1' : '0',
        'is_featured': isFeatured ? '1' : '0',
        'items_color_name': colorName,
        'items_color_code': colorHex,
        'items_size_name': sizeName,
      };

      List<Map<String, dynamic>> preparedImagesData = [];
      if (additionalImages.isNotEmpty) {
        preparedImagesData = _prepareAdditionalImagesData();
      }

      List<String> additionalImagePaths = additionalImages
          .where((file) => file.existsSync())
          .map((file) => file.path)
          .toList();

      print("📤 جارٍ إرسال البيانات إلى السيرفر...");
      var result = await itemData.addProductWithImages(
        categoryId: mainProductData['category_id']!,
        brand: mainProductData['brand']!,
        nameAr: mainProductData['name_ar']!,
        nameEn: mainProductData['name_en']!,
        descAr: mainProductData['desc_ar']!,
        descEn: mainProductData['desc_en']!,
        stock: mainProductData['stock']!,
        price: mainProductData['price']!,
        superPrice: mainProductData['super_price']!,
        countSuperPrice: mainProductData['count_super_price']!,
        discount: mainProductData['discount']!,
        isActive: mainProductData['is_active']!,
        isNew: mainProductData['is_new']!,
        isFeatured: isFeatured ? '1' : '0',
        mainImagePath: mainImage!.path,
        additionalImagesPaths: additionalImagePaths,
        additionalImagesData: preparedImagesData,
        itemsColorName: mainProductData['items_color_name'],
        itemsColorCode: mainProductData['items_color_code'],
        itemsSizeName: mainProductData['items_size_name'],
      );

      print("📥 استلام الرد من السيرفر...");
      result.fold(
        (failure) {
          print("❌ فشل الإضافة: $failure");
          errorMessage = "فشل إضافة المنتج. يرجى المحاولة مرة أخرى";
          Get.snackbar(
            'خطأ',
            errorMessage!,
            backgroundColor: Colors.red,
            colorText: Colors.white,
            duration: const Duration(seconds: 3),
          );
        },
        (success) {
          print("✅ استجابة السيرفر: $success");

          if (success['status'] == 'success') {
            Get.snackbar(
              '🎉 نجاح',
              'تمت إضافة المنتج بنجاح',
              backgroundColor: Colors.green,
              colorText: Colors.white,
              duration: const Duration(seconds: 2),
            );
            ItemControllerImp itemControllerImp = Get.find();
            itemControllerImp.viewItem();
            update();
            clearData();
          } else {
            errorMessage = success['message'] ?? 'حدث خطأ غير معروف';
            Get.snackbar(
              'تحذير',
              errorMessage!,
              backgroundColor: Colors.orange,
              colorText: Colors.white,
            );
          }
        },
      );
    } catch (e) {
      print("❌ خطأ في submitProduct: $e");
      errorMessage = "حدث خطأ أثناء الإرسال: $e";
      Get.snackbar(
        'خطأ',
        errorMessage!,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading = false;
      update();
    }
  }

  /// تنظيف جميع البيانات بعد الإضافة الناجحة
  void clearData() {
    print("🧹 تنظيف البيانات بعد الإضافة الناجحة...");

    // تفريغ controllers النصية
    mainItemNameArController.clear();
    mainItemNameEnController.clear();
    mainItemDescArController.clear();
    mainItemDescEnController.clear();
    mainItemPriceController.clear();
    mainItemSuperPriceController.clear();
    mainItemCountSuperPriceController.clear();
    mainItemDiscountController.clear();
    mainItemStockController.clear();
    mainItemBrandController.clear();
    mainItemColorNameController.clear();
    mainItemColorHexController.clear();
    mainItemSizeNameController.clear();
    mainItemCategoryController.clear(); // 🔴 NEW: تفريغ قسم الماركة

    // إعادة تعيين المتغيرات
    selectedCategoryId = null; // 🔴 MODIFIED: إعادة تعيين قسم الماركة
    isActive = true;
    isNewProduct = true;
    isFeatured = false;

    // تنظيف الصور
    mainImage = null;
    additionalImages.clear();
    additionalImagesData.clear();

    // إعادة تعيين الميزات
    productFeatures.forEach((key, value) {
      productFeatures[key] = false;
    });

    // إعادة تعيين اللون والمقاس المختارين
    selectedColor = null;
    selectedSize = null;

    // إعادة تعيين حالات التحميل
    isLoading = false;
    errorMessage = null;

    update();
    print("✅ تم تنظيف البيانات بنجاح");
  }

  /// ========== CUSTOM FEATURES MANAGEMENT ==========

  /// إضافة ميزة مخصصة
  void addCustomFeature(String feature) {
    if (feature.isNotEmpty && !productFeatures.containsKey(feature)) {
      productFeatures[feature] = true;
      update();

      Get.snackbar(
        '✅ تم الإضافة',
        'تمت إضافة الميزة: $feature',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
      );
    } else if (productFeatures.containsKey(feature)) {
      Get.snackbar(
        '⚠️ تنبيه',
        'الميزة موجودة بالفعل: $feature',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
    }
  }

  /// ========== GETTERS FOR UI ==========

  /// الحصول على قائمة الألوان المتاحة
  List<String> getAvailableColors() {
    return availableColorsList.map((color) => color.colorName ?? '').toList();
  }

  /// الحصول على قائمة المقاسات المتاحة
  List<String> getAvailableSizes() {
    return availableSizesList.map((size) => size.sizeName ?? '').toList();
  }

  /// ========== REFRESH ALL DATA ==========

  /// تحديث جميع البيانات من السيرفر
  Future<void> refreshAllData() async {
    print("🔄 تحديث جميع البيانات...");

    await fetchColorsFromAPI();
    await fetchSizesFromAPI();

    Get.snackbar(
      '✅ تم التحديث',
      'تم تحديث جميع البيانات بنجاح',
      backgroundColor: Colors.green,
      colorText: Colors.white,
      duration: Duration(seconds: 2),
    );
  }

  /// ========== DISPOSE ==========

  @override
  void onClose() {
    print("🧹 تنظيف موارد الكونترولر...");

    // تفريغ controllers النصية
    mainItemNameArController.dispose();
    mainItemNameEnController.dispose();
    mainItemDescArController.dispose();
    mainItemDescEnController.dispose();
    mainItemPriceController.dispose();
    mainItemSuperPriceController.dispose();
    mainItemCountSuperPriceController.dispose();
    mainItemDiscountController.dispose();
    mainItemStockController.dispose();
    mainItemBrandController.dispose();
    mainItemColorNameController.dispose();
    mainItemColorHexController.dispose();
    mainItemSizeNameController.dispose();
    mainItemCategoryController.dispose(); // 🔴 NEW: تفريغ قسم الماركة

    // تفريغ tab controllers
    tabControllerFirst.dispose();
    tabControllerSecond.dispose();

    super.onClose();
    print("✅ تم تنظيف جميع الموارد");
  }

  // 🔴 NEW: إضافة هذه الدوال للمساعدة في التعامل مع الألوان والمقاسات بالمؤشر
  void toggleColorSelectionByIndex(int index) {
    if (index >= 0 && index < availableColorsList.length) {
      final color = availableColorsList[index];
      if (color.colorId != null) {
        toggleColorSelection(color.colorId!);
      }
    }
  }

  void toggleSizeSelectionByIndex(int index) {
    if (index >= 0 && index < availableSizesList.length) {
      final size = availableSizesList[index];
      if (size.sizeId != null) {
        toggleSizeSelection(size.sizeId!);
      }
    }
  }
}
