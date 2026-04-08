import 'package:adminluxeaura/data/datasource/remote/user_orders_data.dart';
import 'package:adminluxeaura/data/datasource/remote/users_data.dart';
import 'package:adminluxeaura/data/model/orders_user_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:adminluxeaura/data/model/users_model.dart';
import 'package:adminluxeaura/core/constant/color.dart';

abstract class UsersManagementController extends GetxController {
  Future<void> getData();
  Future<void> getOrdersUserData(String userId);
  void toggleEditMode();
  void addNewUser();
  void editUser(int userId);
  void deleteUser(int userId);
  void toggleUserStatus(int userId);
  void blockUser(int userId);
  void unblockUser(int userId);
  void resetUserPassword(int userId);
  void saveChanges();
  void searchUsers(String query);
  void filterUsers(String filter);
}

class UsersManagementControllerImp extends UsersManagementController {
  UsersData usersData = UsersData(Get.find());
  UserOrdersData userOrdersData = UserOrdersData(Get.find());
  // قائمة المستخدمين
  List<UsersModel> usersList = [];
  List<UsersModel> filteredUsersList = [];
  List<OrdersUserModel> ordersUser = [];

  // حالة التطبيق
  bool isEditing = false;
  bool isLoading = false;
  String searchQuery = '';
  String currentFilter = 'all'; // all, active, blocked, unapproved

  // بيانات المستخدم الحالي للتحرير
  UsersModel? currentEditingUser;
  int? selectedUserId;

  // Controllers للنماذج
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController passwordController;
  late TextEditingController verifyCodeController;
  late TextEditingController searchController;

  // حالة التحقق
  bool isUserApproved = false;
  bool isUserBlocked = false;

  // إحصائيات
  int get totalUsers => usersList.length;
  int get activeUsers => usersList.where((u) => u.usersApprove == 1 && u.isBlock != 1).length;
  int get blockedUsers => usersList.where((u) => u.isBlock == 1).length;
  int get unapprovedUsers => usersList.where((u) => u.usersApprove == 0).length;
  int get newUsersThisMonth {
    final now = DateTime.now();

    return usersList.where((u) {
      if (u.usersCreate == null) return false;

      final createdAt = DateTime.parse(u.usersCreate!);

      return createdAt.year == now.year &&
          createdAt.month == now.month;
    }).length;
  }


  @override
  void onInit() {
    super.onInit();
    _initializeControllers();
    getData();
    update();

  }

  void _initializeControllers() {
    nameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
    passwordController = TextEditingController();
    verifyCodeController = TextEditingController();
    searchController = TextEditingController();
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    verifyCodeController.dispose();
    searchController.dispose();
    super.onClose();
  }

  @override
  Future<void> getData() async {
    usersList.clear();
    var response = await usersData.viewUsersData();
    if (response['status'] == "success") {
      List listDataUsersResponse = response['data'];
      usersList.addAll(listDataUsersResponse.map((e) => UsersModel.fromJson(e)));
      _applyFilters();
    }
    update();

  }
  @override
  Future<void> getOrdersUserData(String userId)async{
    ordersUser.clear();
    var response = await userOrdersData.viewOrdersUserData(userId);
    if (response['status'] == "success") {
      List listDataUsersOrdersResponse = response['data'];
      ordersUser.addAll(listDataUsersOrdersResponse.map((e) => OrdersUserModel.fromJson(e)));
    }
    update();


  }
  @override
  void toggleEditMode() {
    isEditing = !isEditing;
    if (!isEditing) {
      _clearForm();
    }
    update();
  }

  void _clearForm() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    passwordController.clear();
    verifyCodeController.clear();
    currentEditingUser = null;
    selectedUserId = null;
    isUserApproved = false;
    isUserBlocked = false;
  }

  @override
  void addNewUser() {
    _clearForm();
    currentEditingUser = UsersModel(
      usersId: 0,
      usersCreate: DateTime.now().toString(),
    );
    isEditing = true;
    update();
  }

  @override
  void editUser(int userId) {
    final user = usersList.firstWhere((u) => u.usersId == userId);
    currentEditingUser = user;
    selectedUserId = userId;

    nameController.text = user.usersName ?? '';
    emailController.text = user.usersEmail ?? '';
    phoneController.text = user.usersPhone ?? '';
    isUserApproved = user.usersApprove == 1;
    isUserBlocked = user.isBlock == 1;

    isEditing = true;
    update();
  }

  @override
  void deleteUser(int userId) {
    Get.defaultDialog(
      title: 'حذف المستخدم',
      middleText: 'هل أنت متأكد من حذف هذا المستخدم؟ لا يمكن التراجع عن هذا الإجراء.',
      textConfirm: 'حذف',
      textCancel: 'إلغاء',
      confirmTextColor: Colors.white,
      buttonColor: AppColor.dangerColor,
      cancelTextColor: AppColor.primaryColor,
      onConfirm: () {
        usersList.removeWhere((user) => user.usersId == userId);
        _applyFilters();
        Get.back();

        Get.snackbar(
          'تم الحذف',
          'تم حذف المستخدم بنجاح',
          backgroundColor: Colors.blueAccent,
          colorText: Colors.white,
        );
      },
    );
  }

  @override
  void toggleUserStatus(int userId) {
    final userIndex = usersList.indexWhere((u) => u.usersId == userId);
    if (userIndex != -1) {
      usersList[userIndex].usersApprove = usersList[userIndex].usersApprove == 1 ? 0 : 1;
      _applyFilters();
      update();

      final status = usersList[userIndex].usersApprove == 1 ? 'مفعل' : 'معطل';
      Get.snackbar(
        'تم التحديث',
        'تم تغيير حالة المستخدم إلى $status',
        backgroundColor: Colors.blueAccent,
        colorText: Colors.white,
      );
    }
  }

  @override
  void blockUser(int userId) {
    final userIndex = usersList.indexWhere((u) => u.usersId == userId);
    if (userIndex != -1) {
      usersList[userIndex].isBlock = 1;
      _applyFilters();
      update();

      Get.snackbar(
        'تم الحظر',
        'تم حظر المستخدم بنجاح',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
    }
  }

  @override
  void unblockUser(int userId) {
    final userIndex = usersList.indexWhere((u) => u.usersId == userId);
    if (userIndex != -1) {
      usersList[userIndex].isBlock = 0;
      _applyFilters();
      update();

      Get.snackbar(
        'تم إلغاء الحظر',
        'تم إلغاء حظر المستخدم بنجاح',
        backgroundColor: Colors.blueAccent,
        colorText: Colors.white,
      );
    }
  }

  @override
  void resetUserPassword(int userId) {
    Get.defaultDialog(
      title: 'إعادة تعيين كلمة المرور',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('سيتم إرسال رابط إعادة تعيين كلمة المرور إلى بريد المستخدم.'),
          const SizedBox(height: 20),
          TextField(
            controller: TextEditingController(),
            decoration: const InputDecoration(
              labelText: 'البريد الإلكتروني البديل (اختياري)',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      textConfirm: 'إرسال',
      textCancel: 'إلغاء',
      onConfirm: () {
        Get.back();
        Get.snackbar(
          'تم الإرسال',
          'تم إرسال رابط إعادة التعيين',
          backgroundColor: Colors.blueAccent,
          colorText: Colors.white,
        );
      },
    );
  }

  @override
  void saveChanges() {
    if (!_validateForm()) return;

    try {
      if (currentEditingUser?.usersId == 0) {
        // إضافة مستخدم جديد
        final newUser = UsersModel(
          usersId: usersList.length + 1,
          usersName: nameController.text,
          usersEmail: emailController.text,
          usersPhone: phoneController.text,
          usersApprove: isUserApproved ? 1 : 0,
          isBlock: isUserBlocked ? 1 : 0,
          usersCreate: DateTime.now().toString(),
          usersPassword: passwordController.text.isNotEmpty ? passwordController.text : 'default123',
        );

        usersList.add(newUser);

        Get.snackbar(
          'تم الإضافة',
          'تم إضافة المستخدم الجديد بنجاح',
          backgroundColor: Colors.blueAccent,
          colorText: Colors.white,
        );
      } else {
        // تعديل مستخدم موجود
        final userIndex = usersList.indexWhere((u) => u.usersId == selectedUserId);
        if (userIndex != -1) {
          usersList[userIndex].usersName = nameController.text;
          usersList[userIndex].usersEmail = emailController.text;
          usersList[userIndex].usersPhone = phoneController.text;
          usersList[userIndex].usersApprove = isUserApproved ? 1 : 0;
          usersList[userIndex].isBlock = isUserBlocked ? 1 : 0;

          if (passwordController.text.isNotEmpty) {
            usersList[userIndex].usersPassword = passwordController.text;
          }

          Get.snackbar(
            'تم التحديث',
            'تم تحديث بيانات المستخدم بنجاح',
            backgroundColor: Colors.blueAccent,
            colorText: Colors.white,
          );
        }
      }

      _applyFilters();
      toggleEditMode();

    } catch (e) {
      Get.snackbar(
        'خطأ',
        'حدث خطأ أثناء حفظ البيانات: $e',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
    }
  }

  bool _validateForm() {
    if (nameController.text.isEmpty) {
      Get.snackbar(
        'خطأ',
        'يرجى إدخال اسم المستخدم',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
      return false;
    }

    if (emailController.text.isEmpty || !emailController.text.contains('@')) {
      Get.snackbar(
        'خطأ',
        'يرجى إدخال بريد إلكتروني صحيح',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
      return false;
    }

    if (phoneController.text.isEmpty) {
      Get.snackbar(
        'خطأ',
        'يرجى إدخال رقم الهاتف',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
      return false;
    }

    if (currentEditingUser?.usersId == 0 && passwordController.text.isEmpty) {
      Get.snackbar(
        'خطأ',
        'يرجى إدخال كلمة المرور للمستخدم الجديد',
        backgroundColor: AppColor.dangerColor,
        colorText: Colors.white,
      );
      return false;
    }

    return true;
  }

  @override
  void searchUsers(String query) {
    searchQuery = query;
    _applyFilters();
  }

  @override
  void filterUsers(String filter) {
    currentFilter = filter;
    _applyFilters();
  }

  void _applyFilters() {
    List<UsersModel> result = List.from(usersList);

    // تطبيق البحث
    if (searchQuery.isNotEmpty) {
      result = result.where((user) {
        return (user.usersName ?? '').toLowerCase().contains(searchQuery.toLowerCase()) ||
            (user.usersEmail ?? '').toLowerCase().contains(searchQuery.toLowerCase()) ||
            (user.usersPhone ?? '').contains(searchQuery);
      }).toList();
    }

    // تطبيق الفلتر
    switch (currentFilter) {
      case 'active':
        result = result.where((user) => user.usersApprove == 1 && user.isBlock != 1).toList();
        break;
      case 'inactive':
        result = result.where((user) => user.usersApprove == 0 ).toList();
        break;
      case 'blocked':
        result = result.where((user) => user.isBlock == 1).toList();
        break;
    }

    filteredUsersList = result;
    update();
  }

  // دالة لتحويل التاريخ إلى تنسيق جميل
  String formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dateString;
    }
  }

  // الحصول على معلومات المستخدم حسب ID
  UsersModel? getUserById(int userId) {
    try {
      return usersList.firstWhere((user) => user.usersId == userId);
    } catch (e) {
      return null;
    }
  }

}