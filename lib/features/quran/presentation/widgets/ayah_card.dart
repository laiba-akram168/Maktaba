import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import 'arabic_text_widget.dart';

class AyahCard extends StatelessWidget {
  final int number;
  final String text;
  final String? translation;

  const AyahCard({
    super.key,
    required this.number,
    required this.text,
    this.translation,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: AppColors.gold.withOpacity(0.1),
                child: Text(
                  '$number',
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: AppColors.gold,
                  ),
                ),
              ),
              const Spacer(),
              const Icon(Icons.share_outlined, size: 18, color: AppColors.muted),
              const SizedBox(width: 12),
              const Icon(Icons.bookmark_border_rounded, size: 18, color: AppColors.muted),
            ],
          ),
          const SizedBox(height: 16),
          ArabicTextWidget(text: text),
          if (translation != null) ...[
            const SizedBox(height: 16),
            Text(
              translation!,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.ink,
                height: 1.5,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
