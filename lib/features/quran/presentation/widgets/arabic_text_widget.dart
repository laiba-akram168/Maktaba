import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class ArabicTextWidget extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color? color;
  final TextAlign textAlign;

  const ArabicTextWidget({
    super.key,
    required this.text,
    this.fontSize = 24,
    this.color,
    this.textAlign = TextAlign.center,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      textDirection: TextDirection.rtl,
      style: TextStyle(
        fontFamily: 'Amiri',
        fontSize: fontSize,
        color: color ?? AppColors.ink,
        height: 2.0,
      ),
    );
  }
}
