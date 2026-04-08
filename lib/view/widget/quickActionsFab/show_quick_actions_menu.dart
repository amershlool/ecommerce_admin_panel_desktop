import 'package:adminluxeaura/controller/categories_controller.dart';
import 'package:adminluxeaura/view/widget/addCategoryDialog/show_add_category_dialog.dart';
import 'package:adminluxeaura/view/widget/addCouponDialog/show_add_coupon_dialog.dart';
import 'package:adminluxeaura/view/widget/addProductDialog/show_add_product_dialog.dart';
import 'package:adminluxeaura/view/widget/quickActionsFab/build_quick_action_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ShowQuickActionsMenu extends StatelessWidget {
  final bool isDarkMode;

  const ShowQuickActionsMenu({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(10),

      child:
      SizedBox(
        width: MediaQuery.of(context).size.width * 0.4,
        height: MediaQuery.of(context).size.height * 0.8,

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'إضافة جديد',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.white : Colors.grey[800],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),

            Expanded(
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                childAspectRatio: 1.2,
                padding: const EdgeInsets.all(10),
                children: [
                  BuildQuickActionItem(
                    icon: Icons.shopping_bag,
                    label: 'منتج',
                    onTap: () {
                      showDialog(
                        context: context,
                        barrierColor: Colors.black54,
                        builder: (context) {
                          return ProfessionalAddProductDialog(
                            isDarkMode: isDarkMode,
                          );
                        },
                      );
                    },
                    isDarkMode: isDarkMode,
                  ),
                  BuildQuickActionItem(
                    icon: Icons.category,
                    label: 'قسم',
                    onTap: () {
                      showDialog(
                        context: context,
                        barrierColor: Colors.black54,
                        builder: (context) {
                          return AddCategoryDialog(
                            onSave: (onSave) {},
                            isDarkMode: isDarkMode,
                          );
                        },
                      );
                    },
                    isDarkMode: isDarkMode,
                  ),
                  BuildQuickActionItem(
                    icon: Icons.local_offer,
                    label: 'كوبون',
                    onTap: () {
                      showDialog(
                        context: context,
                        barrierColor: Colors.black54,
                        builder: (context) {
                          return AddCouponDialog(
                            isDarkMode: isDarkMode,
                          );
                        },
                      );
                    },
                    isDarkMode: isDarkMode,
                  ),
                  BuildQuickActionItem(
                    icon: Icons.campaign,
                    label: 'إعلان',
                    onTap: () {},
                    isDarkMode: isDarkMode,
                  ),
                  BuildQuickActionItem(
                    icon: Icons.calendar_today,
                    label: 'عرض',
                    onTap: () {},
                    isDarkMode: isDarkMode,
                  ),
                  BuildQuickActionItem(
                    icon: Icons.description,
                    label: 'مقال',
                    onTap: () {},
                    isDarkMode: isDarkMode,
                  ),
                  BuildQuickActionItem(
                    icon: Icons.people,
                    label: 'عميل',
                    onTap: () {},
                    isDarkMode: isDarkMode,
                  ),
                  BuildQuickActionItem(
                    icon: Icons.settings,
                    label: 'إعدادات',
                    onTap: () {},
                    isDarkMode: isDarkMode,
                  ),
                  BuildQuickActionItem(
                    icon: Icons.help,
                    label: 'مساعدة',
                    onTap: () {},
                    isDarkMode: isDarkMode,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
