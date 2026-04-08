import 'package:flutter/material.dart';

class BuildButtonCardOrderTabBar extends StatelessWidget {
final  String text;
final IconData icon;
final Color color;
final VoidCallback onTap;
  const BuildButtonCardOrderTabBar({super.key, required this.text, required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: ElevatedButton.icon(
          onPressed: onTap,
          icon: Icon(icon, size: 18),
          label: Text(text),
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white, backgroundColor: color,
            padding: EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
    );
  }
}
