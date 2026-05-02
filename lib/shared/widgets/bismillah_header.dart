import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class BismillahHeader extends StatelessWidget {
  final double fontSize;
  const BismillahHeader({super.key, this.fontSize = 18});

  @override
  Widget build(BuildContext context) {
    return Text(
      'بِسْمِ اللهِ الرَّحْمٰنِ الرَّحِيْمِ',
      style: TextStyle(
        fontFamily: 'Amiri',
        fontSize: fontSize,
        color: AppColors.goldLight,
        height: 2.0,
      ),
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.center,
    );
  }
}
