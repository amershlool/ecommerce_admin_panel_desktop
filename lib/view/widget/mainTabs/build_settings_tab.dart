import 'package:flutter/material.dart';

class BuildSettingsTab extends StatelessWidget {
  final bool isDarkMode;

  const BuildSettingsTab({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'System Settings - Coming Soon',
        style: TextStyle(
          fontSize: 24,
          color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
        ),
      ),
    );
  }
}
