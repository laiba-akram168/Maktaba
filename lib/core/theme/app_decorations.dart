import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';

class AppDecorations {
  AppDecorations._();

  static BoxDecoration get cardDecoration => BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.r12),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      );

  static InputDecoration get searchInputDecoration => InputDecoration(
        hintText: 'Search...',
        prefixIcon: const Icon(Icons.search, color: AppColors.muted),
        filled: true,
        fillColor: AppColors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSizes.s16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.rFull),
          borderSide: BorderSide.none,
        ),
      );
}
