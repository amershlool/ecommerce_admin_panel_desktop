import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildHeaderCardViewCoupon extends StatelessWidget {
  final bool isExpired ;
  final bool isExpiringSoon ;
  final String discount ;

  const BuildHeaderCardViewCoupon({super.key, required this.isExpired, required this.isExpiringSoon, required this.discount});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        gradient: isExpired
            ? LinearGradient(
          colors: [
            AppColor.dangerColor,
            AppColor.dangerColor.withValues(alpha: 0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        )
            : isExpiringSoon
            ? LinearGradient(
          colors: [
            AppColor.accentColor,
            AppColor.accentColor.withValues(alpha: 0.7),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        )
            : LinearGradient(
          colors: [
            AppColor.primaryColor,
            AppColor.secondaryColor,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(14),
          topRight: Radius.circular(14),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment:  MainAxisAlignment.spaceBetween,

        children: [
          // Discount
          Text(
            '$discount%',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.black,
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
            ),
          ),
          // Status
          Icon(
            isExpired
                ? Icons.block_rounded

                : Icons.pause_circle_rounded,
            size: 18,
            color: Colors.black,
          ),
        ],
      ),
    );
  }
}
