import 'package:flutter/material.dart';

class BuildHeaderTableListCustomerTab extends StatelessWidget {
  final bool isDarkMode ;
  const BuildHeaderTableListCustomerTab({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
   return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.white10 : Colors.grey[50],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
        border: Border(
          bottom: BorderSide(
            color: isDarkMode
                ? Colors.white12
                : Colors.grey[200]!,
          ),
        ),
      ),
      child: const Row(
        children: [
          Expanded(flex: 2, child: Text('العميل')),
          Expanded(flex: 1, child: Text('الحالة')),
          Expanded(flex: 1, child: Text('تاريخ التسجيل')),
          Expanded(flex: 2, child: Text('الإجراءات', textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}
