/// Alıştırma akışının UI prototipi ve yerel istatistik takibi.
import 'package:flutter/material.dart';

import '../../app/constants/app_colors.dart';
import '../../data/dummy_data.dart';
import '../../data/models/letter.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/info_card.dart';
import '../../shared/widgets/primary_button.dart';
import '../../shared/widgets/secondary_button.dart';
import '../../shared/widgets/section_header.dart';

class PracticeScreen extends StatefulWidget {
  final String? letterId;

  const PracticeScreen({super.key, this.letterId});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  int _attemptCount = 0;
  int _correctCount = 0;

  void _markAttempt({required bool correct}) {
    setState(() {
      _attemptCount += 1;
      if (correct) {
        _correctCount += 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final Letter targetLetter =
        DummyData.letterById(widget.letterId ?? '') ?? DummyData.letters.first;
    final String targetSyllable = targetLetter.exampleSyllables.isNotEmpty
        ? targetLetter.exampleSyllables.first
        : '—';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Alıştırma'),
      ),
      body: AppBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: [
              const SectionHeader(title: 'Hedef Harf'),
              const SizedBox(height: 12),
              InfoCard(
                icon: Icons.center_focus_strong,
                title: targetLetter.titleTr,
                subtitle: 'Latin ipucu: ${targetLetter.latinHint}',
                child: Center(
                  child: Text(
                    targetLetter.arabicChar,
                    style: const TextStyle(
                      fontFamily: 'Amiri',
                      fontSize: 64,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              InfoCard(
                icon: Icons.auto_awesome,
                title: 'Hedef Hece',
                subtitle: 'Bugün bu heceye odaklanıyoruz.',
                accentColor: AppColors.secondary,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Chip(
                    label: Text(
                      targetSyllable,
                      style: const TextStyle(
                        fontFamily: 'Amiri',
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    backgroundColor: AppColors.secondary.withOpacity(0.15),
                    side: BorderSide(
                      color: AppColors.secondary.withOpacity(0.4),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              PrimaryButton(
                label: 'Dinle (Örnek)',
                icon: Icons.volume_up_rounded,
                onPressed: () {},
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                label: 'Kaydet (Yakında)',
                icon: Icons.mic_none_rounded,
                onPressed: null,
              ),
              const SizedBox(height: 6),
              Text(
                'Kayıt özelliği yakında eklenecek.',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: AppColors.muted),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: SecondaryButton(
                      label: 'Doğru İşaretle',
                      icon: Icons.check_circle_outline,
                      onPressed: () => _markAttempt(correct: true),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SecondaryButton(
                      label: 'Yanlış İşaretle',
                      icon: Icons.cancel_outlined,
                      onPressed: () => _markAttempt(correct: false),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const SectionHeader(title: 'Bugünkü İstatistik'),
              const SizedBox(height: 12),
              InfoCard(
                icon: Icons.bar_chart_rounded,
                title: 'Deneme Sayısı',
                subtitle: '$_attemptCount deneme',
                accentColor: AppColors.primary,
                child: Text(
                  'Doğru sayısı: $_correctCount',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
