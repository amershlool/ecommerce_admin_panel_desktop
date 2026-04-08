import 'package:adminluxeaura/view/widget/addCategoryDialog/show_add_category_dialog.dart';
import 'package:adminluxeaura/view/widget/viewCategoryDialog/category_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:adminluxeaura/controller/categories_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/categories_model.dart';
import 'package:flutter_svg/svg.dart';

class CategoriesPage extends StatelessWidget {
  final CategoriesController controller = Get.find();


  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(
      builder: (context, setState) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          insetPadding: EdgeInsets.all(16),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.92,
            height: MediaQuery.of(context).size.height * 0.88,
            constraints: BoxConstraints(
              maxWidth: 1300,
              maxHeight: 850,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 60,
                  spreadRadius: 0,
                  offset: Offset(0, 20),
                ),
              ],
            ),
            child: Column(
              children: [
                // Header Premium
                Container(
                  height: 70,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColor.primaryColor,
                        Color(0xFF7C3AED).withOpacity(0.9),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28),
                    ),
                  ),
                  child: Stack(
                    children: [
                      // Background Pattern
                      Positioned(
                        top: -30,
                        right: -30,
                        child: Opacity(
                          opacity: 0.1,
                          child: SvgPicture.asset(
                            'assets/patterns/circles.svg',
                            width: 150,
                            height: 150,
                          ),
                        ),
                      ),

                      // Content
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Row(
                          children: [
                            // Logo
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                  width: 1.5,
                                ),
                              ),
                              child: Icon(
                                Icons.widgets_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),

                            SizedBox(width: 16),

                            // Title
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'إدارة الأقسام',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  GetBuilder<CategoriesController>(
                                    builder: (controller) {
                                      return Text(
                                        '${controller.totalCategories} قسم • ${controller.activeCategories} نشط',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.white.withOpacity(0.8),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),

                            // Close Button
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.2),
                                ),
                              ),
                              child: IconButton(
                                icon: Icon(
                                  Icons.close_rounded,
                                  size: 18,
                                ),
                                color: Colors.white,
                                onPressed: () => Get.back(),
                                padding: EdgeInsets.zero,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Main Content
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        // Top Bar - Search & Filters
                        Row(
                          children: [
                            // Search Box
                            Expanded(
                              child: Container(
                                height: 46,
                                decoration: BoxDecoration(
                                  color: Color(0xFFF8FAFC),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: Color(0xFFE2E8F0),
                                    width: 1.5,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 16, right: 12),
                                      child: Icon(
                                        Icons.search_rounded,
                                        size: 20,
                                        color: AppColor.primaryColor.withOpacity(0.6),
                                      ),
                                    ),
                                    Expanded(
                                      child: TextField(
                                        decoration: InputDecoration(
                                          hintText: 'بحث في الأقسام...',
                                          border: InputBorder.none,
                                          hintStyle: TextStyle(
                                            color: Color(0xFF94A3B8),
                                            fontSize: 14,
                                          ),
                                        ),
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Color(0xFF334155),
                                        ),
                                        onChanged: controller.filterCategories,
                                      ),
                                    ),
                                    if (controller.searchQuery.isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.only(right: 12),
                                        child: GestureDetector(
                                          onTap: controller.clearSearch,
                                          child: Container(
                                            width: 26,
                                            height: 26,
                                            decoration: BoxDecoration(
                                              color: Color(0xFFE2E8F0),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(
                                              Icons.close_rounded,
                                              size: 16,
                                              color: Color(0xFF64748B),
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),

                            SizedBox(width: 12),

                            // Filter Button
                            Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: Color(0xFFE2E8F0),
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.03),
                                    blurRadius: 10,
                                  ),
                                ],
                              ),
                              child: PopupMenuButton<String>(
                                itemBuilder: (context) => [
                                  PopupMenuItem(
                                    value: 'name_asc',
                                    child: Row(
                                      children: [
                                        Icon(Icons.sort_by_alpha_rounded, size: 18),
                                        SizedBox(width: 8),
                                        Text('الاسم من أ-ي'),
                                      ],
                                    ),
                                  ),
                                  PopupMenuItem(
                                    value: 'name_desc',
                                    child: Row(
                                      children: [
                                        Icon(Icons.sort_by_alpha_rounded, size: 18),
                                        SizedBox(width: 8),
                                        Text('الاسم من ي-أ'),
                                      ],
                                    ),
                                  ),
                                  PopupMenuItem(
                                    value: 'date_new',
                                    child: Row(
                                      children: [
                                        Icon(Icons.access_time_rounded, size: 18),
                                        SizedBox(width: 8),
                                        Text('الأحدث'),
                                      ],
                                    ),
                                  ),
                                  PopupMenuItem(
                                    value: 'active_first',
                                    child: Row(
                                      children: [
                                        Icon(Icons.check_circle_rounded, size: 18),
                                        SizedBox(width: 8),
                                        Text('النشطة أولاً'),
                                      ],
                                    ),
                                  ),
                                ],
                                onSelected: (value) => controller.sortCategories(value),
                                child: Icon(
                                  Icons.filter_list_rounded,
                                  size: 20,
                                  color: AppColor.primaryColor,
                                ),
                              ),
                            ),

                            SizedBox(width: 12),

                            // Add Button
                            Container(
                              height: 46,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    AppColor.primaryColor,
                                    AppColor.primaryColor.withOpacity(0.9),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColor.primaryColor.withOpacity(0.3),
                                    blurRadius: 15,
                                    spreadRadius: 0,
                                    offset: Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: ElevatedButton.icon(
                                onPressed: () => _showAddDialog(),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  foregroundColor: Colors.white,
                                  shadowColor: Colors.transparent,
                                  padding: EdgeInsets.symmetric(horizontal: 18),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                icon: Icon(
                                  Icons.add_rounded,
                                  size: 20,
                                ),
                                label: Text(
                                  'إضافة قسم',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 20),

                        // Stats Cards - Mini
                        GetBuilder<CategoriesController>(
                          builder: (controller) {
                            return Row(
                              children: [
                                Expanded(
                                  child: _buildMiniStatCard(
                                    title: 'إجمالي الأقسام',
                                    value: controller.totalCategories.toString(),
                                    icon: Icons.category_rounded,
                                    color: AppColor.primaryColor,
                                    trend: '+2',
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: _buildMiniStatCard(
                                    title: 'نشطة',
                                    value: controller.activeCategories.toString(),
                                    icon: Icons.check_circle_rounded,
                                    color: AppColor.secondaryColor,
                                    trend: '100%',
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: _buildMiniStatCard(
                                    title: 'غير نشطة',
                                    value: (controller.totalCategories - controller.activeCategories).toString(),
                                    icon: Icons.cancel_rounded,
                                    color: AppColor.dangerColor,
                                    trend: '0%',
                                  ),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: _buildMiniStatCard(
                                    title: 'جديدة',
                                    value: controller.categories.where((c) => c.isNew).length.toString(),
                                    icon: Icons.new_releases_rounded,
                                    color: AppColor.accentColor,
                                    trend: '🔥',
                                  ),
                                ),
                              ],
                            );
                          },
                        ),

                        SizedBox(height: 20),

                        // Categories Grid Title
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Row(
                            children: [
                              Text(
                                'جميع الأقسام',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1E293B),
                                ),
                              ),
                              SizedBox(width: 8),
                              GetBuilder<CategoriesController>(
                                builder: (controller) {
                                  return Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Color(0xFFF1F5F9),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      '${controller.filteredCategories.length}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColor.primaryColor,
                                      ),
                                    ),
                                  );
                                },
                              ),
                              Spacer(),
                              // Refresh Button
                              GestureDetector(
                                onTap: controller.refreshCategories,
                                child: Container(
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFF8FAFC),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: Color(0xFFE2E8F0),
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.refresh_rounded,
                                    size: 18,
                                    color: AppColor.primaryColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 16),

                        // Categories Grid
                        Expanded(
                          child: GetBuilder<CategoriesController>(
                            builder: (controller) {
                              if (controller.isLoading && controller.filteredCategories.isEmpty) {
                                return _buildShimmerLoader();
                              }

                              if (controller.errorMessage.isNotEmpty) {
                                return _buildErrorWidget();
                              }

                              if (controller.filteredCategories.isEmpty) {
                                return _buildEmptyWidget();
                              }

                              return GridView.builder(
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: _getCrossAxisCount(context),
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 20,
                                  childAspectRatio: 0.60,
                                ),
                                padding: EdgeInsets.only(bottom: 20),
                                itemCount: controller.filteredCategories.length,
                                itemBuilder: (context, index) {
                                  final category = controller.filteredCategories[index];
                                  return CategoryCard(
                                    category: category,
                                    onTap: () => _showCategoryDetails(category),
                                    onEdit: () => _showEditDialog(category),
                                    onToggle: () => _toggleCategoryStatus(category),
                                    onDelete: () => _showDeleteDialog(category),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ============ Mini Stat Card ============
  Widget _buildMiniStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    required String trend,
  }) {
    return Container(
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Color(0xFFF1F5F9),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: color.withOpacity(0.2),
                width: 1.5,
              ),
            ),
            child: Icon(
              icon,
              size: 18,
              color: color,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E293B),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              trend,
              style: TextStyle(
                fontSize: 10,
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============ Shimmer Loader ============
  Widget _buildShimmerLoader() {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.85,
      ),
      itemCount: 10,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(16),
          ),
        );
      },
    );
  }

  // ============ Error Widget ============
  Widget _buildErrorWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColor.dangerColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.error_outline_rounded,
              size: 40,
              color: AppColor.dangerColor,
            ),
          ),
          SizedBox(height: 20),
          Text(
            'حدث خطأ في التحميل',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1E293B),
            ),
          ),
          SizedBox(height: 8),
          Text(
            controller.errorMessage,
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF64748B),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: controller.refreshCategories,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.primaryColor,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }

  // ============ Empty Widget ============
  Widget _buildEmptyWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Color(0xFFF8FAFC),
              shape: BoxShape.circle,
              border: Border.all(
                color: Color(0xFFE2E8F0),
                width: 2,
              ),
            ),
            child: Icon(
              Icons.category_outlined,
              size: 48,
              color: Color(0xFFCBD5E1),
            ),
          ),
          SizedBox(height: 20),
          Text(
            controller.searchQuery.isEmpty
                ? 'لا توجد أقسام مضافة'
                : 'لا توجد نتائج',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1E293B),
            ),
          ),
          SizedBox(height: 8),
          Text(
            controller.searchQuery.isEmpty
                ? 'ابدأ بإضافة أول قسم إلى متجرك'
                : 'حاول البحث باستخدام مصطلحات أخرى',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF64748B),
            ),
          ),
          SizedBox(height: 24),
          if (controller.searchQuery.isEmpty)
            ElevatedButton.icon(
              onPressed: () => _showAddDialog(),
              icon: Icon(Icons.add_rounded, size: 18),
              label: Text('إضافة قسم جديد'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primaryColor,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
            ),
        ],
      ),
    );
  }

  // ============ Dialog Functions ============
  void _showCategoryDetails(CategoriesModel category) {
    // Get.dialog(
    //   CategoryDetailsDialog(category: category),
    //   barrierColor: Colors.black.withOpacity(0.5),
    //   barrierDismissible: true,
    // );
  }

  void _showAddDialog() {
    Get.dialog(
      AddCategoryDialog(
        onSave: (onSave) {},
        isDarkMode: false,
      ),
      barrierColor: Colors.black.withOpacity(0.5),
      barrierDismissible: true,
    );
  }

  void _showEditDialog(CategoriesModel category) {
    // Get.dialog(
    //   AddEditCategoryDialog(category: category),
    //   barrierColor: Colors.black.withOpacity(0.5),
    //   barrierDismissible: true,
    // );
  }

  void _toggleCategoryStatus(CategoriesModel category) {
    final newStatus = !category.isActiveStatus;
    // controller.toggleCategoryStatus(category);
  }

  void _showDeleteDialog(CategoriesModel category) {
    Get.dialog(
      AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: AppColor.dangerColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.delete_forever_rounded,
                size: 30,
                color: AppColor.dangerColor,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'تأكيد الحذف',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColor.dangerColor,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'هل أنت متأكد من حذف القسم التالي؟',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF334155),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Color(0xFFE2E8F0),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.category_rounded,
                      size: 22,
                      color: AppColor.primaryColor,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          category.displayName,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                        if (category.categoriesNameEn != null)
                          Text(
                            category.categoriesNameEn!,
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF64748B),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8),
            Text(
              '⚠️ هذا الإجراء لا يمكن التراجع عنه',
              style: TextStyle(
                fontSize: 12,
                color: AppColor.dangerColor.withOpacity(0.8),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'إلغاء',
              style: TextStyle(
                fontSize: 15,
                color: Color(0xFF64748B),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              // controller.deleteCategory(category.categoriesId!);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.dangerColor,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 28, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
            ),
            child: Text('نعم، احذف القسم'),
          ),
        ],
        actionsPadding: EdgeInsets.only(bottom: 24, left: 24, right: 24),
      ),
      barrierColor: Colors.black.withOpacity(0.6),
    );
  }

  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1400) return 7;
    if (width > 1200) return 6;
    if (width > 1000) return 5;
    if (width > 800) return 4;
    if (width > 600) return 3;
    return 2;
  }
}