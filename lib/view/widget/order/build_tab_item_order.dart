import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildTabItemOrder extends StatelessWidget {
 final String label;
 final   IconData icon;
 final int? badgeCount ;
  const BuildTabItemOrder({super.key, required this.label, required this.icon, this.badgeCount});

  @override
  Widget build(BuildContext context) {
    return Tab(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18),
          SizedBox(width: 8),
          Text(label),
          if (badgeCount != null && badgeCount! > 0) ...[
            SizedBox(width: 8),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColor.dangerColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                badgeCount.toString(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
