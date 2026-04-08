import 'package:adminluxeaura/core/constant/color.dart';
import 'package:flutter/material.dart';

class BuildSidebarItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final int? tabIndex;
  final int badgeCount;
  final bool isExpanded;
  final bool isDarkMode ;
  final void Function()? onTap ;


  const  BuildSidebarItem({
    super.key,
    required this.icon,
    required this.title,
    this.tabIndex,
    this.badgeCount = 0,
    this.isExpanded = true,
    this.isDarkMode = false,required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                Stack(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color:  isDarkMode ? Colors.grey[800] : Colors.grey[100],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        icon,
                        color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                        size: 20,
                      ),
                    ),
                    if (badgeCount > 0)
                      Positioned(
                        top: -2,
                        right: -2,
                        child: Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: AppColor.dangerColor,
                            borderRadius: BorderRadius.circular(9),
                            border: Border.all(color: isDarkMode ? Colors.grey[850]! : Colors.white, width: 2),
                          ),
                          child: Center(
                            child: Text(
                              badgeCount > 9 ? '9+' : badgeCount.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight:  FontWeight.normal,
                        color:isDarkMode ? Colors.grey[300] : Colors.grey[700],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
