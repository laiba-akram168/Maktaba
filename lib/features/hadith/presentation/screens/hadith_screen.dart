import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../../../shared/widgets/ornament_divider.dart';
import '../providers/hadith_provider.dart';

class HadithScreen extends ConsumerWidget {
  const HadithScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hadithAsync = ref.watch(hadithProvider);

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text(
          'Daily Hadith',
          style: TextStyle(fontFamily: 'Amiri', fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded, color: AppColors.ink),
            onPressed: () {
              ref.read(hadithRefreshCountProvider.notifier).state++;
            },
          ),
        ],
      ),
      body: hadithAsync.when(
        data: (hadith) => SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              _buildHadithCard(hadith),
              const SizedBox(height: 32),
              _buildActionButtons(context, hadith),
            ],
          ),
        ),
        loading: () => const MaktabaLoadingWidget(),
        error: (err, stack) => MaktabaErrorWidget(
          message: err.toString(),
          onRetry: () => ref.refresh(hadithProvider),
        ),
      ),
    );
  }

  Widget _buildHadithCard(dynamic hadith) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border, width: 0.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildBadge(hadith.bookName, AppColors.sage),
              if (hadith.grade != null) ...[
                const SizedBox(width: 8),
                _buildBadge(hadith.grade!, AppColors.gold),
              ],
            ],
          ),
          const SizedBox(height: 24),
          if (hadith.arabic.isNotEmpty) ...[
            Text(
              hadith.arabic,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Amiri',
                fontSize: 22,
                color: AppColors.ink,
                height: 2.0,
              ),
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 24),
            const OrnamentDivider(),
            const SizedBox(height: 24),
          ],
          Text(
            hadith.english,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              color: AppColors.ink,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Hadith No: ${hadith.hadithNumber}',
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.muted,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: color.withOpacity(0.2), width: 0.5),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, dynamic hadith) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _CircleButton(icon: Icons.share_outlined, onTap: () {}),
        const SizedBox(width: 20),
        _CircleButton(icon: Icons.bookmark_border_rounded, onTap: () {}),
        const SizedBox(width: 20),
        _CircleButton(icon: Icons.copy_rounded, onTap: () {}),
      ],
    );
  }
}

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: IconButton(
        icon: Icon(icon, color: AppColors.gold, size: 22),
        onPressed: onTap,
      ),
    );
  }
}
