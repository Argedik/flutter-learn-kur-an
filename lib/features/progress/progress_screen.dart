/// Kullanıcının ilerleme özetini gösteren basit gösterge paneli.
import 'package:flutter/material.dart';

import '../../app/constants/app_colors.dart';
import '../../data/dummy_data.dart';
import '../../data/models/practice_result.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/info_card.dart';
import '../../shared/widgets/section_header.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final results = DummyData.practiceResults;
    final totalAttempts = results.fold<int>(
      0,
      (sum, item) => sum + item.attemptCount,
    );
    final totalCorrect = results.fold<int>(
      0,
      (sum, item) => sum + item.correctCount,
    );
    final accuracy = totalAttempts == 0
        ? 0
        : (totalCorrect / totalAttempts * 100).round();
    final PracticeResult? latest = results.isEmpty
        ? null
        : results.reduce(
            (a, b) => a.date.isAfter(b.date) ? a : b,
          );
    final latestLetter = latest == null
        ? '—'
        : DummyData.letterById(latest.letterId)?.titleTr ?? '—';

    return Scaffold(
      appBar: AppBar(
        title: const Text('İlerleme'),
      ),
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: 'Genel Özet'),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: InfoCard(
                        icon: Icons.repeat_rounded,
                        title: 'Toplam Deneme',
                        subtitle: '$totalAttempts tekrar',
                        accentColor: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: InfoCard(
                        icon: Icons.verified_rounded,
                        title: 'Doğruluk',
                        subtitle: '%$accuracy',
                        accentColor: AppColors.success,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                InfoCard(
                  icon: Icons.history_rounded,
                  title: 'En Son Çalışılan Harf',
                  subtitle: latestLetter,
                  accentColor: AppColors.secondary,
                ),
                const SizedBox(height: 24),
                const SectionHeader(title: 'Son Alıştırmalar'),
                const SizedBox(height: 12),
                Expanded(
                  child: ListView.separated(
                    itemCount: results.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final result = results[index];
                      final letterTitle =
                          DummyData.letterById(result.letterId)?.titleTr ?? '—';
                      final ratio = result.attemptCount == 0
                          ? 0
                          : (result.correctCount / result.attemptCount * 100)
                              .round();

                      return InfoCard(
                        icon: Icons.star_border_rounded,
                        title: letterTitle,
                        subtitle:
                            '${result.attemptCount} deneme · %$ratio doğru',
                        accentColor: AppColors.primary,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
