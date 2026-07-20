import 'package:flutter/material.dart';
class Responsive {
  final BuildContext context;
  late final double screenWidth;
  late final double screenHeight;
 Responsive(this.context){
  final size = MediaQuery.of(context).size;
   screenWidth = size.width;
    screenHeight = size.height;

 }
 double get buttonSize => screenWidth / 5.2;
 double get buttonGap => screenWidth * 0.03;
   double get expressionFontSize => screenWidth * 0.1;
  double get resultFontSize => screenWidth * 0.085;
}