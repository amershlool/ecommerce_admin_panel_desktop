import 'package:flutter/material.dart';

class BuildHeaderCustomerTab extends StatelessWidget {
  final bool isDarkMode ;
  final void Function(String)? onChangedSearch ;
  final String currentFilter ;
  final void Function(String?)? onChangedFiltered;
  const BuildHeaderCustomerTab({super.key, required this.isDarkMode,required this.onChangedSearch, required this.currentFilter,required this.onChangedFiltered});

  @override
  Widget build(BuildContext context) {
   return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'العملاء',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'إدارة وتتبع جميع العملاء',
                style: TextStyle(
                  fontSize: 14,
                  color:isDarkMode ? Colors.white70 : Colors.grey[600],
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
                  onChanged: onChangedSearch,
                  decoration: InputDecoration(
                    hintText: 'ابحث عن عميل...',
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
                      DropdownMenuItem(value: 'all', child: Text('جميع المستخدمين')),
                      DropdownMenuItem(value: 'active', child: Text('المستخدمين النشطين')),
                      DropdownMenuItem(value: 'inactive', child: Text('غير نشط')),
                      DropdownMenuItem(value: 'blocked', child: Text('محظور')),
                    ],
                    onChanged: onChangedFiltered,
                    dropdownColor: isDarkMode ? const Color(0xFF1E1E28) : Colors.white,
                    style: TextStyle(
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
