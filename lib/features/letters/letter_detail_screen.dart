/// Seçilen harfin detaylarını ve örnek hecelerini gösterir.
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/constants/app_colors.dart';
import '../../app/router.dart';
import '../../data/dummy_data.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/info_card.dart';
import '../../shared/widgets/primary_button.dart';
import '../../shared/widgets/section_header.dart';

class LetterDetailScreen extends StatelessWidget {
  final String letterId;

  const LetterDetailScreen({super.key, required this.letterId});

  @override
  Widget build(BuildContext context) {
    final letter = DummyData.letterById(letterId);

    return Scaffold(
      appBar: AppBar(
        title: Text(letter?.titleTr ?? 'Harf Detayı'),
      ),
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: letter == null
                ? EmptyState(
                    title: 'Harf bulunamadı',
                    description:
                        'Seçtiğin harf listede yok. Harfler ekranına geri dönebilirsin.',
                    icon: Icons.help_outline,
                    action: PrimaryButton(
                      label: 'Harfler Listesi',
                      onPressed: () => context.goNamed(AppRoute.letters.name),
                      isExpanded: false,
                    ),
                  )
                : ListView(
                    children: [
                      Center(
                        child: Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.primary.withOpacity(0.15),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              letter.arabicChar,
                              style: const TextStyle(
                                fontFamily: 'Amiri',
                                fontSize: 72,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: Text(
                          letter.titleTr,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ),
                      const SizedBox(height: 20),
                      InfoCard(
                        icon: Icons.info_outline,
                        title: 'Kısa Açıklama',
                        subtitle: letter.descriptionTr,
                      ),
                      const SizedBox(height: 12),
                      InfoCard(
                        icon: Icons.translate,
                        title: 'Latin İpucu',
                        subtitle: '${letter.titleTr}: ${letter.latinHint}',
                        accentColor: AppColors.secondary,
                      ),
                      const SizedBox(height: 20),
                      const SectionHeader(title: 'Örnek Heceler'),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: letter.exampleSyllables.map((syllable) {
                          return Chip(
                            label: Text(
                              syllable,
                              style: const TextStyle(
                                fontFamily: 'Amiri',
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            backgroundColor:
                                AppColors.secondary.withOpacity(0.15),
                            side: BorderSide(
                              color: AppColors.secondary.withOpacity(0.4),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),
                      PrimaryButton(
                        label: 'Alıştırmaya Başla',
                        icon: Icons.play_circle_fill_rounded,
                        onPressed: () => context.goNamed(
                          AppRoute.practice.name,
                          queryParameters: {'letterId': letter.id},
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
