import 'package:adminluxeaura/linkapi.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/data/model/categories_model.dart';

class CategoryCard extends StatelessWidget {
  final CategoriesModel category;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const CategoryCard({
    Key? key,
    required this.category,
    required this.onTap,
    required this.onEdit,
    required this.onToggle,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Color(0xFFF1F5F9),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 15,
                spreadRadius: 0,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Background Pattern
              Positioned(
                top: 0,
                right: 0,
                child: Opacity(
                  opacity: 0.05,
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        colors: [
                          AppColor.primaryColor,
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image Section
                  Container(
                    height: 120,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFFF8FAFC),
                          Color(0xFFF1F5F9),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Stack(
                      children: [
                        // Image
                        Center(
                          child: Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  spreadRadius: 0,
                                ),
                              ],
                              border: Border.all(
                                color: Colors.white.withOpacity(0.8),
                                width: 1,
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: category.hasImage
                                  ? _buildCategoryImage()
                                  : _buildPlaceholderIcon(),
                            ),
                          ),
                        ),

                      ],
                    ),
                  ),

                  // Content
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Title & Description
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                category.displayName,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1E293B),
                                  height: 1.3,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),

                              SizedBox(height: 4),

                              if (category.categoriesNameEn != null &&
                                  category.categoriesNameEn!.isNotEmpty)
                                Text(
                                  category.categoriesNameEn!,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF64748B),
                                    fontWeight: FontWeight.w500,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),

                              SizedBox(height: 6),

                              Text(
                                category.displayDescription,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF94A3B8),
                                  height: 1.4,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),

                          // Actions & Info
                          Column(
                            children: [
                              // Created Date
                              Row(
                                children: [
                                  Icon(
                                    Icons.access_time_rounded,
                                    size: 10,
                                    color: Color(0xFFCBD5E1),
                                  ),
                                  SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      _formatDate(category.categoriesCreatedAt),
                                      style: TextStyle(
                                        fontSize: 9,
                                        color: Color(0xFF94A3B8),
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 8),

                              // Actions
                              Container(
                                height: 32,
                                decoration: BoxDecoration(
                                  color: Color(0xFFF8FAFC),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  children: [
                                    // Edit Button
                                    Expanded(
                                      child: _buildActionButton(
                                        icon: Icons.edit_rounded,
                                        label: 'تعديل',
                                        color: AppColor.primaryColor,
                                        onPressed: onEdit,
                                      ),
                                    ),

                                    // Divider
                                    Container(
                                      width: 1,
                                      height: 20,
                                      color: Color(0xFFE2E8F0),
                                    ),

                                    // Toggle Button
                                    Expanded(
                                      child: _buildActionButton(
                                        icon: category.isActiveStatus
                                            ? Icons.toggle_on_rounded
                                            : Icons.toggle_off_rounded,
                                        label: category.isActiveStatus ? 'تعطيل' : 'تفعيل',
                                        color: category.isActiveStatus
                                            ? AppColor.secondaryColor
                                            : Color(0xFF94A3B8),
                                        onPressed: onToggle,
                                      ),
                                    ),

                                    // Divider
                                    Container(
                                      width: 1,
                                      height: 20,
                                      color: Color(0xFFE2E8F0),
                                    ),

                                    // Delete Button
                                    Expanded(
                                      child: _buildActionButton(
                                        icon: Icons.delete_outline_rounded,
                                        label: 'حذف',
                                        color: AppColor.dangerColor,
                                        onPressed: onDelete,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryImage() {
    return category.isSvgImage
        ? SvgPicture.network(
     "${AppLink.imageCategories}/${category.categoriesImageURL}",
      fit: BoxFit.contain,
      placeholderBuilder: (context) => _buildPlaceholderIcon(),
    )
        : ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        category.categoriesImageURL!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            _buildPlaceholderIcon(),
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Center(
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColor.primaryColor,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPlaceholderIcon() {
    return Icon(
      Icons.category_rounded,
      size: 28,
      color: AppColor.primaryColor.withOpacity(0.4),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 32,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 14,
                color: color,
              ),
              SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  fontSize: 8,
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'غير محدد';
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) return 'اليوم';
    if (difference.inDays == 1) return 'أمس';
    if (difference.inDays < 7) return 'قبل ${difference.inDays} يوم';
    if (difference.inDays < 30) return 'قبل ${(difference.inDays / 7).floor()} أسبوع';

    return '${date.day}/${date.month}/${date.year}';
  }
}