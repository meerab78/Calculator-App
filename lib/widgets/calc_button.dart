import 'package:calculator_app/constants/app_colors.dart';
import 'package:calculator_app/constants/app_text_styles.dart';
import 'package:flutter/material.dart';


enum CalcButtonType { number, operatorType, ac, equals }

/// A single round calculator button. Reused 20 times in the grid,
/// so styling only needs to be written once, here.
class CalcButton extends StatelessWidget {
  final String label;
  final double size;
  final CalcButtonType type;
  final VoidCallback onTap;

  const CalcButton({
    super.key,
    required this.label,
    required this.size,
    required this.onTap,
    this.type = CalcButtonType.number,
  });

  Color get _bgColor {
    switch (type) {
      case CalcButtonType.ac:
        return AppColors.acButton;
      case CalcButtonType.equals:
        return AppColors.equalsButton;
      case CalcButtonType.operatorType:
        return AppColors.operatorButton;
      case CalcButtonType.number:
        return AppColors.numberButton;
    }
  }

  TextStyle get _textStyle {
    switch (type) {
      case CalcButtonType.equals:
        return AppTextStyles.buttonEquals;
      case CalcButtonType.operatorType:
      case CalcButtonType.ac:
        return AppTextStyles.buttonOperator;
      case CalcButtonType.number:
        return AppTextStyles.buttonNumber;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _bgColor,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          child: Text(label, style: _textStyle),
        ),
      ),
    );
  }
}
