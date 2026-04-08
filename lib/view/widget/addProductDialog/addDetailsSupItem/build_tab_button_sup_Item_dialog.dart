import 'package:flutter/material.dart';

class BuildTabButtonSupItemDialog extends StatelessWidget {
  final String label;
  final  int tabIndex;
  final int currentTab ;
  final void Function()? onTap ;
  const BuildTabButtonSupItemDialog({super.key, required this.label, required this.tabIndex, required this.currentTab,required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isSelected = currentTab == tabIndex;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            margin: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: isSelected ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              boxShadow: isSelected
                  ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                ),
              ]
                  : [],
            ),
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.blueAccent : Colors.grey[600],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
