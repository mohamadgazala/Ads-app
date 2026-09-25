import 'package:flutter/material.dart';

extension ResponsiveExtension on num {
  double w(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return this * (screenWidth / 390);
  }

  double h(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    return this * (screenHeight / 844);
  }

  double r(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double scaleW = screenWidth / 390;
    double scaleH = screenHeight / 844;
    return this * ((scaleW + scaleH) / 2);
  }

  // double sp(BuildContext context) {
  //   double screenWidth = MediaQuery.of(context).size.width;
  //   return this * (screenWidth / 390);
  // }
}
