import 'package:calculator_app/constants/app_text_styles.dart';
import 'package:calculator_app/utils/responsive.dart';
import 'package:flutter/material.dart';

class CalcDisplay extends StatelessWidget {
  final String display;
  final String preview;

  const CalcDisplay({
    super.key,
    required this.display,
    required this.preview,
  });

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: Text(
              display,
              style: AppTextStyles.expression.copyWith(
                fontSize: responsive.expressionFontSize.clamp(28, 46),
              ),
            ),
          ),
          const SizedBox(height: 10),
        
          SizedBox(
            width: double.infinity,
            height: preview.isEmpty ? 0 : 40,
            child: preview.isEmpty
                ? null
                : Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      preview,
                      textAlign: TextAlign.right,
                      style: AppTextStyles.result.copyWith(
                        fontSize: responsive.resultFontSize.clamp(20, 32),
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: 16),
          const Icon(Icons.expand_less, color: Colors.black38),
        ],
      ),
    );
  }
}