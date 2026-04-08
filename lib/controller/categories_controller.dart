import 'dart:async';

import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/datasource/remote/categories_data.dart';
import 'package:adminluxeaura/data/model/categories_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoriesController extends GetxController {
  // Dependency Injection
  final CategoriesData categoriesData = CategoriesData(Get.find());

  // State
  List<CategoriesModel> listCategoriesData = [];
  List<CategoriesModel> _filteredCategories = [];
  bool _isLoading = false;
  bool _isRefreshing = false;
  String _errorMessage = '';
  String _searchQuery = '';
  String _sortBy = 'name_asc';
  int _selectedCategoryId = -1;
  CategoriesModel? _selectedCategory;
  Timer? _searchTimer;

  // Getters
  List<CategoriesModel> get categories => listCategoriesData;
  List<CategoriesModel> get filteredCategories => _filteredCategories;
  bool get isLoading => _isLoading;
  bool get isRefreshing => _isRefreshing;
  String get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  String get sortBy => _sortBy;
  int get totalCategories => listCategoriesData.length;
  int get activeCategories => listCategoriesData.where((c) => c.isActiveStatus).length;
  CategoriesModel? get selectedCategory => _selectedCategory;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    update();

  }

  @override
  void onClose() {
    _searchTimer?.cancel();
    super.onClose();
  }

  // ============ API Operations ============

  Future<void> fetchCategories({bool showLoading = true}) async {
    try {
      if (showLoading) _setLoading(true);
      _setErrorMessage('');

      final response = await categoriesData.viewCategoriesData();

      if (response is Map<String, dynamic>) {
        await _handleApiResponse(response);
      } else if (response is List) {
        _handleListResponse(response);
      } else {
        _setErrorMessage('تنسيق البيانات غير متوقع');
      }
    } catch (e) {
      _handleError(e);
    } finally {
      if (showLoading) _setLoading(false);
    }
  }

  Future<void> _handleApiResponse(Map<String, dynamic> response) async {
    if (response['status'] == 'success' || response['success'] == true) {
      final data = response['data'] ?? response['categories'] ?? [];

      if (data is List) {
        _updateCategoriesList(data);
      } else {
        _setErrorMessage('تنسيق البيانات غير صحيح');
      }
    } else {
      _setErrorMessage(response['message'] ?? 'فشل تحميل البيانات');
    }
  }

  void _handleListResponse(List response) {
    _updateCategoriesList(response);
  }

  void _updateCategoriesList(List<dynamic> data) {
    final List<CategoriesModel> loadedCategories = [];

    for (var item in data) {
      if (item is Map<String, dynamic>) {
        try {
          loadedCategories.add(CategoriesModel.fromJson(item));
        } catch (e) {
          print('⚠️ خطأ في تحويل القسم: $e');
        }
      }
    }

    listCategoriesData = loadedCategories;
    _applyFilters();
    update();
  }

  void _handleError(dynamic e) {
    final errorMsg = e.toString();
    _setErrorMessage(errorMsg.contains('SocketException')
        ? 'فشل الاتصال بالخادم'
        : 'خطأ: $errorMsg'
    );
  }

  Future<void> refreshCategories() async {
    _isRefreshing = true;
    update();

    await fetchCategories(showLoading: false);

    _isRefreshing = false;
    update();
  }

  // ============ CRUD Operations ============

  // Future<void> addCategory(CategoriesModel category) async {
  //   try {
  //     _setLoading(true);
  //
  //     final response = await categoriesData.addCategoryData(category.toJson());
  //
  //     if (response is Map<String, dynamic> &&
  //         (response['status'] == 'success' || response['success'] == true)) {
  //
  //       await _fetchAndUpdate();
  //       _showSuccessSnackbar('تمت إضافة القسم بنجاح');
  //     } else {
  //       _setErrorMessage(response['message'] ?? 'فشل إضافة القسم');
  //     }
  //   } catch (e) {
  //     _setErrorMessage('خطأ في إضافة القسم: ${e.toString()}');
  //   } finally {
  //     _setLoading(false);
  //   }
  // }

  // Future<void> updateCategory(CategoriesModel category) async {
  //   try {
  //     _setLoading(true);
  //
  //     final response = await categoriesData.updateCategoryData(category.toJson());
  //
  //     if (response is Map<String, dynamic> &&
  //         (response['status'] == 'success' || response['success'] == true)) {
  //
  //       await _fetchAndUpdate();
  //       _showSuccessSnackbar('تم تحديث القسم بنجاح', isUpdate: true);
  //     } else {
  //       _setErrorMessage(response['message'] ?? 'فشل تحديث القسم');
  //     }
  //   } catch (e) {
  //     _setErrorMessage('خطأ في تحديث القسم: ${e.toString()}');
  //   } finally {
  //     _setLoading(false);
  //   }
  // }

  // Future<void> deleteCategory(int categoryId) async {
  //   try {
  //     _setLoading(true);
  //
  //     final response = await categoriesData.deleteCategoryData(categoryId);
  //
  //     if (response is Map<String, dynamic> &&
  //         (response['status'] == 'success' || response['success'] == true)) {
  //
  //       await _fetchAndUpdate();
  //       _showSuccessSnackbar('تم حذف القسم بنجاح', isDelete: true);
  //     } else {
  //       _setErrorMessage(response['message'] ?? 'فشل حذف القسم');
  //     }
  //   } catch (e) {
  //     _setErrorMessage('خطأ في حذف القسم: ${e.toString()}');
  //   } finally {
  //     _setLoading(false);
  //   }
  // }

  // Future<void> toggleCategoryStatus(CategoriesModel category) async {
  //   try {
  //     final newStatus = !category.isActiveStatus;
  //     final updatedCategory = category.copyWith(isActive: newStatus);
  //
  //     final response = await categoriesData.toggleCategoryStatusData(
  //       category.categoriesId!,
  //       newStatus,
  //     );
  //
  //     if (response is Map<String, dynamic> &&
  //         (response['status'] == 'success' || response['success'] == true)) {
  //
  //       await _fetchAndUpdate();
  //       _showSuccessSnackbar(
  //         newStatus ? 'تم تفعيل القسم' : 'تم تعطيل القسم',
  //         isUpdate: true,
  //       );
  //     }
  //   } catch (e) {
  //     _setErrorMessage('خطأ في تغيير الحالة: ${e.toString()}');
  //   }
  // }

  Future<void> _fetchAndUpdate() async {
    await fetchCategories(showLoading: false);
  }

  // ============ UI Operations ============

  void showCategoryDetails(CategoriesModel category) {
    _selectedCategory = category;
    update();

    // Get.dialog(
    //   CategoryDetailsDialog(),
    //   barrierDismissible: true,
    //   barrierColor: Colors.black54,
    // );
  }

  void showAddEditDialog({CategoriesModel? category}) {
    _selectedCategory = category;
    update();

    // Get.dialog(
    //   AddEditCategoryDialog(),
    //   barrierDismissible: true,
    //   barrierColor: Colors.black54,
    // );
  }

  void filterCategories(String query) {
    _searchQuery = query;

    _searchTimer?.cancel();
    _searchTimer = Timer(Duration(milliseconds: 300), () {
      _applyFilters();
    });
  }

  void _applyFilters() {
    if (_searchQuery.isEmpty) {
      _filteredCategories = List.from(listCategoriesData);
    } else {
      final query = _searchQuery.toLowerCase();
      _filteredCategories = listCategoriesData.where((category) {
        final nameAr = category.categoriesNameAr?.toLowerCase() ?? '';
        final nameEn = category.categoriesNameEn?.toLowerCase() ?? '';
        final descAr = category.categoriesDescriptionAr?.toLowerCase() ?? '';
        final descEn = category.categoriesDescriptionEn?.toLowerCase() ?? '';

        return nameAr.contains(query) ||
            nameEn.contains(query) ||
            descAr.contains(query) ||
            descEn.contains(query);
      }).toList();
    }

    _sortCategories();
    update();
  }

  void sortCategories(String sortBy) {
    _sortBy = sortBy;
    _sortCategories();
    update();
  }

  void _sortCategories() {
    switch (_sortBy) {
      case 'name_asc':
        _filteredCategories.sort((a, b) => a.displayName.compareTo(b.displayName));
        break;
      case 'name_desc':
        _filteredCategories.sort((a, b) => b.displayName.compareTo(a.displayName));
        break;
      case 'date_new':
        _filteredCategories.sort((a, b) => (b.categoriesCreatedAt ?? DateTime(2000))
            .compareTo(a.categoriesCreatedAt ?? DateTime(2000)));
        break;
      case 'date_old':
        _filteredCategories.sort((a, b) => (a.categoriesCreatedAt ?? DateTime(2000))
            .compareTo(b.categoriesCreatedAt ?? DateTime(2000)));
        break;
      case 'active_first':
        _filteredCategories.sort((a, b) => b.isActiveStatus ? 1 : -1);
        break;
    }
  }

  // ============ Helpers ============

  void _setLoading(bool loading) {
    _isLoading = loading;
    update();
  }

  void _setErrorMessage(String message) {
    _errorMessage = message;
    update();
  }

  void _showSuccessSnackbar(String message, {
    bool isUpdate = false,
    bool isDelete = false,
  }) {
    Get.snackbar(
      'نجاح',
      message,
      backgroundColor: isDelete ? AppColor.dangerColor :
      isUpdate ? AppColor.primaryColor : AppColor.secondaryColor,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: Duration(seconds: 2),
      margin: EdgeInsets.all(10),
      borderRadius: 8,
    );
  }

  Color getStatusColor(bool isActive) {
    return isActive ? AppColor.secondaryColor : AppColor.dangerColor;
  }

  IconData getStatusIcon(bool isActive) {
    return isActive ? Icons.check_circle : Icons.cancel;
  }

  void clearSearch() {
    _searchQuery = '';
    _applyFilters();
  }

  void resetSelection() {
    _selectedCategory = null;
    _selectedCategoryId = -1;
    update();
  }
}