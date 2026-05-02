import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../providers/prayer_provider.dart';

class PrayerTimesScreen extends ConsumerWidget {
  const PrayerTimesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prayerAsync = ref.watch(prayerTimesProvider);
    final city = ref.watch(prayerCityProvider);

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text(
          'Prayer Times',
          style: TextStyle(fontFamily: 'Amiri', fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.location_on_outlined, color: AppColors.ink),
            onPressed: () {
              // TODO: Change city
            },
          ),
        ],
      ),
      body: prayerAsync.when(
        data: (prayer) => ListView(
          padding: const EdgeInsets.all(24),
          children: [
            _buildMainCard(prayer, city),
            const SizedBox(height: 32),
            _buildPrayerList(prayer),
          ],
        ),
        loading: () => const MaktabaLoadingWidget(),
        error: (err, stack) => MaktabaErrorWidget(
          message: err.toString(),
          onRetry: () => ref.refresh(prayerTimesProvider),
        ),
      ),
    );
  }

  Widget _buildMainCard(dynamic prayer, String city) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            city,
            style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            prayer.hijriDate,
            style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 12),
          ),
          const SizedBox(height: 24),
          const Text(
            'Next Prayer',
            style: TextStyle(color: Colors.white60, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(
            prayer.nextPrayer,
            style: const TextStyle(
              fontFamily: 'Amiri',
              fontSize: 36,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          _buildRemainingTime(),
        ],
      ),
    );
  }

  Widget _buildRemainingTime() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(50),
      ),
      child: const Text(
        '- 02:45:10',
        style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildPrayerList(dynamic prayer) {
    final prayers = prayer.allPrayers as Map<String, String>;
    return Column(
      children: prayers.entries.map((e) {
        final isNext = prayer.nextPrayer == e.key;
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: isNext ? AppColors.gold.withOpacity(0.1) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isNext ? AppColors.gold : AppColors.border,
              width: 0.5,
            ),
          ),
          child: Row(
            children: [
              Text(
                e.key,
                style: TextStyle(
                  fontWeight: isNext ? FontWeight.bold : FontWeight.normal,
                  color: AppColors.ink,
                ),
              ),
              const Spacer(),
              Text(
                e.value,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isNext ? AppColors.gold : AppColors.ink,
                ),
              ),
              const SizedBox(width: 12),
              Icon(
                isNext ? Icons.notifications_active : Icons.notifications_none,
                size: 18,
                color: isNext ? AppColors.gold : AppColors.muted,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
