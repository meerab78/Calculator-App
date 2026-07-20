import 'package:calculator_app/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'calc_button.dart';



class ButtonGrid extends StatelessWidget {
  final void Function(String key) onKeyPress;

  const ButtonGrid({super.key, required this.onKeyPress});

  static const List<List<String>> _layout = [
    ['AC', '⌫', '%', '÷'],
    ['7', '8', '9', '×'],
    ['4', '5', '6', '-'],
    ['1', '2', '3', '+'],
    ['0', '.', '='],
  ];

  CalcButtonType _typeFor(String label) {
    if (label == 'AC') return CalcButtonType.ac;
    if (label == '=') return CalcButtonType.equals;
    if ('÷×-+%⌫'.contains(label)) return CalcButtonType.operatorType;
    return CalcButtonType.number;
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);
    final buttonSize = responsive.buttonSize.clamp(56.0, 90.0);
    final gap = responsive.buttonGap.clamp(8.0, 20.0);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: gap, vertical: gap),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: _layout.map((row) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: gap / 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: row.map((label) {
                return CalcButton(
                  label: label,
                  size: buttonSize,
                  type: _typeFor(label),
                  onTap: () => onKeyPress(label),
                );
              }).toList(),
            ),
          );
        }).toList(),
      ),
    );
  }
}