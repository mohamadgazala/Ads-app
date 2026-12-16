import 'package:flutter/material.dart';

extension ResponsiveExtension on num {
  double w(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    return this * (screenWidth / 390);
  }

  double h(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    return this * (screenHeight / 844);
  }

  double r(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final scaleW = size.width / 390;
    final scaleH = size.height / 844;
    return this * ((scaleW + scaleH) / 2);
  }

  double sp(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    return this * (screenWidth / 390);
  }
}
