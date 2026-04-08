import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuildHeaderManagementUserDialog extends StatelessWidget {
  final bool isDarkMode;

  final TextEditingController? controllerSearch;
  final void Function(String)? onChangedSearch;

  final String currentFilter;

  final void Function(String?)? onChangedFilterUsers;

  const BuildHeaderManagementUserDialog({
    super.key,
    required this.isDarkMode,
    required this.controllerSearch,
    required this.onChangedSearch,
    required this.currentFilter,
    required this.onChangedFilterUsers,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF16161D) : AppColor.background2,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        border: Border(
          bottom: BorderSide(
            color: isDarkMode ? Colors.white12 : Colors.grey[200]!,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'إدارة المستخدمين',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : AppColor.primaryColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'إدارة كاملة لحسابات المستخدمين في النظام',
                style: TextStyle(
                  fontSize: 14,
                  color: isDarkMode ? Colors.white70 : Colors.grey[600],
                ),
              ),
            ],
          ),
          Row(
            children: [
              // Search
              Container(
                width: 300,
                height: 40,
                decoration: BoxDecoration(
                  color: isDarkMode ? Colors.white10 : Colors.grey[100],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: controllerSearch,
                  onChanged: onChangedSearch,
                  decoration: InputDecoration(
                    hintText: 'ابحث عن مستخدم...',
                    hintStyle: TextStyle(
                      color: isDarkMode ? Colors.white60 : Colors.grey[500],
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: isDarkMode ? Colors.white60 : Colors.grey[500],
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  style: TextStyle(
                    color: isDarkMode ? Colors.white : Colors.black,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Filter Dropdown
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: isDarkMode ? Colors.white10 : Colors.grey[100],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: currentFilter,
                    icon: Icon(
                      Icons.filter_list,
                      color: isDarkMode ? Colors.white60 : Colors.grey[600],
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'all',
                        child: Text('جميع المستخدمين'),
                      ),
                      DropdownMenuItem(
                        value: 'active',
                        child: Text('المستخدمين النشطين'),
                      ),
                      DropdownMenuItem(
                        value: 'inactive',
                        child: Text('المستخدمين غير المفعلين'),
                      ),
                      DropdownMenuItem(
                        value: 'blocked',
                        child: Text('المستخدمين المحظورين'),
                      ),
                    ],
                    onChanged: onChangedFilterUsers,
                    dropdownColor: isDarkMode
                        ? const Color(0xFF1E1E28)
                        : Colors.white,
                    style: TextStyle(
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Close Button
              IconButton(
                onPressed: () => Get.back(),
                icon: Icon(
                  Icons.close,
                  color: isDarkMode ? Colors.white70 : Colors.grey[600],
                  size: 24,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
