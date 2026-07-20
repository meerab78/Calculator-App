import 'package:flutter/material.dart';
import 'app_colors.dart';
class AppTextStyles {
  AppTextStyles._();
  static const TextStyle expression =TextStyle(
    fontSize: 38,
    color: AppColors.expressionText,
    fontWeight: FontWeight.w800
  );
    static const TextStyle result = TextStyle(
    fontSize: 32,
    color: AppColors.resultText,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle buttonNumber = TextStyle(
    fontSize: 26,
    color: AppColors.buttonText,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle buttonOperator = TextStyle(
    fontSize: 24,
    color: AppColors.buttonText,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle buttonEquals = TextStyle(
    fontSize: 26,
    color: AppColors.equalsText,
    fontWeight: FontWeight.w600,
  );
}