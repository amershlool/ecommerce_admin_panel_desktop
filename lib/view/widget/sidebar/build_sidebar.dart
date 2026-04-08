import 'package:adminluxeaura/controller/coupon_controller.dart';
import 'package:adminluxeaura/controller/home_controller.dart';
import 'package:adminluxeaura/controller/marketing_controller.dart';
import 'package:adminluxeaura/controller/orders_controller.dart';
import 'package:adminluxeaura/controller/users_controller.dart';
import 'package:adminluxeaura/core/constant/color.dart';
import 'package:adminluxeaura/view/widget/sidebar/build_sidebar_item.dart';
import 'package:adminluxeaura/view/widget/viewCategoryDialog/categories_dialog.dart';
import 'package:adminluxeaura/view/widget/viewCouponDialog/show_coupon_management_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildSidebar extends StatelessWidget {
  final bool isDarkMode;

  const BuildSidebar({super.key, this.isDarkMode = false});

  @override
  Widget build(BuildContext context) {
    final double sidebarWidth = MediaQuery.of(context).size.width * 0.15;
    final OrdersController ordersController = Get.find();
    final MarketingControllerImp marketingControllerImp = Get.find();
    final UsersManagementControllerImp usersManagementControllerImp =
        Get.find();
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: sidebarWidth,
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[850] : Colors.white,
        border: Border(
          right: BorderSide(
            color: isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(2, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          // رأس الشريط الجانبي
          Container(
            padding: const EdgeInsets.all(16),
            height: 80,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColor.primaryColor, Colors.purple.shade600],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.store, color: Colors.white, size: 24),
                ),

                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'E-Shop Pro',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isDarkMode ? Colors.white : Colors.grey[800],
                        ),
                      ),
                      Text(
                        'Admin Panel',
                        style: TextStyle(
                          fontSize: 12,
                          color: isDarkMode
                              ? Colors.grey[400]
                              : Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // قائمة التنقل
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: GetBuilder<HomeControllerImp>(
                  builder: (controller) {
                    return Column(
                      children: [
                        BuildSidebarItem(
                          icon: Icons.dashboard,
                          title: 'Dashboard',
                          tabIndex: 1,
                          onTap: () {
                            controller.changeTab(0);
                          },
                        ),
                        BuildSidebarItem(
                          icon: Icons.inventory_2,
                          title: 'Products',
                          tabIndex: 2,
                          onTap: () {
                            controller.changeTab(1);
                          },
                        ),
                        BuildSidebarItem(
                          icon: Icons.shopping_cart,
                          title: 'Orders',
                          tabIndex: 3,
                          badgeCount: ordersController.allOrders.length,
                          onTap: () {
                            controller.changeTab(2);
                          },
                        ),
                        BuildSidebarItem(
                          icon: Icons.people,
                          title: 'Customers',
                          tabIndex: 4,
                          badgeCount:
                              usersManagementControllerImp.usersList.length,
                          onTap: () {
                            controller.changeTab(3);
                          },
                        ),
                        BuildSidebarItem(
                          icon: Icons.campaign,
                          title: 'Marketing',
                          tabIndex: 5,
                          badgeCount: marketingControllerImp.advertisements.length ,
                          onTap: () {
                            controller.changeTab(4);
                          },
                        ),
                        BuildSidebarItem(
                          icon: Icons.settings,
                          title: 'Settings',
                          tabIndex: 6,
                          onTap: () {
                            controller.changeTab(5);
                          },
                        ),
                        const SizedBox(height: 24),

                        // قسم الإدارة
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'MANAGEMENT',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: isDarkMode
                                      ? Colors.grey[500]
                                      : Colors.grey[500],
                                  letterSpacing: 1,
                                ),
                              ),
                              const SizedBox(height: 8),
                              BuildSidebarItem(
                                icon: Icons.category,
                                title: 'Categories',
                                onTap: () {
                                  Get.dialog(CategoriesPage());
                                },
                              ),
                              BuildSidebarItem(
                                icon: Icons.local_offer,
                                title: 'Coupons',
                                onTap: () {
                                  final CouponControllerImp couponControllerIm =
                                      Get.find();
                                  couponControllerIm.viewCoupon();
                                  showDialog(
                                    context: context,
                                    barrierColor: Colors.black.withOpacity(0.6),
                                    barrierDismissible: true,
                                    builder: (context) =>
                                        ShowCouponManagementDialog(
                                          isDarkMode: isDarkMode,
                                        ),
                                  );
                                },
                              ),
                              BuildSidebarItem(
                                icon: Icons.analytics,
                                title: 'Analytics',
                                onTap: () {},
                              ),
                              BuildSidebarItem(
                                icon: Icons.receipt,
                                title: 'Reports',
                                onTap: () {},
                              ),
                              BuildSidebarItem(
                                icon: Icons.security,
                                title: 'Security',
                                onTap: () {},
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // قسم المحتوى
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'CONTENT',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: isDarkMode
                                      ? Colors.grey[500]
                                      : Colors.grey[500],
                                  letterSpacing: 1,
                                ),
                              ),
                              const SizedBox(height: 8),
                              BuildSidebarItem(
                                icon: Icons.edit,
                                title: 'Blog',
                                onTap: () {},
                              ),
                              BuildSidebarItem(
                                icon: Icons.comment,
                                title: 'Reviews',
                                onTap: () {},
                              ),
                              BuildSidebarItem(
                                icon: Icons.help,
                                title: 'FAQs',
                                onTap: () {},
                              ),
                              BuildSidebarItem(
                                icon: Icons.contact_support,
                                title: 'Support',
                                onTap: () {},
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),

          // الجزء السفلي من الشريط الجانبي
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.blue.shade600, Colors.blue.shade800],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Center(
                    child: Text(
                      'SA',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Amer Shlool',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: isDarkMode ? Colors.white : Colors.grey[800],
                        ),
                      ),
                      Text(
                        'مدير النظام',
                        style: TextStyle(
                          fontSize: 12,
                          color: isDarkMode
                              ? Colors.grey[400]
                              : Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.more_vert,
                    color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
