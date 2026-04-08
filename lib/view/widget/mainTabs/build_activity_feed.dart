import 'package:adminluxeaura/view/widget/mainTabs/build_activity_item.dart';
import 'package:flutter/material.dart';

class BuildActivityFeed extends StatelessWidget {
  final bool isDarkMode;

  final List<Map<String, dynamic>> activities;

  const BuildActivityFeed({
    super.key,
    required this.isDarkMode,
    required this.activities,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey[800] : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'آخر النشاطات',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isDarkMode ? Colors.white : Colors.grey[800],
            ),
          ),

          const SizedBox(height: 16),

          Column(
            children: activities
                .map(
                  (activity) => BuildActivityItem(
                    activity: activity,
                    isDarkMode: isDarkMode,
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );

  }
}
