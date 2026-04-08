import 'package:flutter/material.dart';

class BuildColorTagOrderDetails extends StatelessWidget {
  final String label;
  final String value;
  final String? colorHex;

  const BuildColorTagOrderDetails({
    super.key,
    required this.label,
    required this.value,
    this.colorHex,
  });

  @override
  Widget build(BuildContext context) {
    // تحويل hex code إلى Color
    Color tagColor = _parseColor(colorHex);

    // تحديد لون النص بناءً على لون الخلفية
    Color textColor = _getContrastColor(tagColor);

    return Container(
      margin: const EdgeInsets.only(right: 4),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: tagColor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: tagColor.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // دائرة صغيرة للون
          Container(
            width: 10,
            height: 10,
            margin: const EdgeInsets.only(right: 4),
            decoration: BoxDecoration(
              color: tagColor,
              shape: BoxShape.circle,
              border: Border.all(
                color: textColor.withOpacity(0.3),
                width: 0.5,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 10,
              color: Colors.black,
            ),
          ),
          Text(
            ' :$label',
            style: TextStyle(
              fontSize: 10,
              color: Colors.black.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  Color _parseColor(String? hex) {
    if (hex == null || hex.isEmpty) return Colors.grey;

    try {
      String colorHex = hex.replaceAll('#', '');

      if (colorHex.startsWith('0x')) {
        colorHex = colorHex.substring(2);
      }

      if (colorHex.length == 6) {
        return Color(int.parse('0xFF$colorHex'));
      } else if (colorHex.length == 8) {
        return Color(int.parse('0x$colorHex'));
      }
    } catch (e) {
      print('Error parsing color: $e');
    }

    return Colors.grey;
  }

  Color _getContrastColor(Color backgroundColor) {
    double luminance = backgroundColor.computeLuminance();
    return luminance > 0.5 ? Colors.black : Colors.white;
  }
}