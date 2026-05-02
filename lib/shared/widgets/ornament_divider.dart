import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class OrnamentDivider extends StatelessWidget {
  const OrnamentDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Container(height: 0.5, color: AppColors.border)),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          width: 6,
          height: 6,
          decoration: const BoxDecoration(
            color: AppColors.gold,
            shape: BoxShape.circle,
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 4,
          height: 4,
          decoration: BoxDecoration(
            color: AppColors.gold.withOpacity(0.5),
            shape: BoxShape.circle,
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          width: 6,
          height: 6,
          decoration: const BoxDecoration(
            color: AppColors.gold,
            shape: BoxShape.circle,
          ),
        ),
        Expanded(child: Container(height: 0.5, color: AppColors.border)),
      ],
    );
  }
}
