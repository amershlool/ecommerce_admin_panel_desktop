import 'package:flutter/material.dart';

class BuildProductTagOrderDetails extends StatelessWidget {
 final String label;
 final String value;
 final Color color;
  const BuildProductTagOrderDetails({super.key, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 4),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Text(
            value,

            style: TextStyle(fontSize: 10, color: Colors.black),
          ),
          Text(
            ' : $label',

            style: TextStyle(fontSize: 10, color: Colors.black),
          ),
        ],
      ),
    );
  }
}
