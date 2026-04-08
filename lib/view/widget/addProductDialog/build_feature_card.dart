import 'package:flutter/material.dart';

class BuildFeatureCard extends StatelessWidget {
  final String feature;
  final bool isSelected;
  final int index;
  final bool isDarkMode;
  final Function(bool) onChanged;

  const BuildFeatureCard({
    super.key,
    required this.feature,
    required this.isSelected,
    required this.index,
    required this.isDarkMode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isSelected
          ? Colors.blueAccent.withOpacity(0.2)
          : isDarkMode
          ? const Color(0xFF2D2D2D)
          : Colors.white,
      elevation: isSelected ? 4 : 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isSelected
              ? Colors.blueAccent
              : isDarkMode
              ? const Color(0xFF404040)
              : Colors.grey[300]!,
          width: isSelected ? 1.5 : 1,
        ),
      ),
      child: InkWell(
        onTap: () {
          onChanged(!isSelected);
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              // Checkbox
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.blueAccent
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: isSelected
                        ? Colors.blueAccent
                        : isDarkMode
                        ? Colors.grey[600]!
                        : Colors.grey[400]!,
                    width: 2,
                  ),
                ),
                child: isSelected
                    ? const Icon(
                  Icons.check,
                  size: 14,
                  color: Colors.white,
                )
                    : null,
              ),

              const SizedBox(width: 12),

              // Feature Name
              Expanded(
                child: Text(
                  feature,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isSelected
                        ? Colors.blueAccent
                        : isDarkMode
                        ? Colors.grey[300]
                        : Colors.grey[700],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}