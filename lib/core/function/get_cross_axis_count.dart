import 'package:flutter/material.dart';

int getCrossAxisCount(BuildContext context) {
  final width = MediaQuery.of(context).size.width;
  if (width > 1400) return 5;
  if (width > 1100) return 4;
  if (width > 800) return 3;
  if (width > 600) return 2;
  return 1;
}
