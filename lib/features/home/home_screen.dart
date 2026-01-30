/// Ana sayfa: temel navigasyon kartlarını sunar.
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/constants/app_colors.dart';
import '../../app/router.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/fade_slide_in.dart';
import '../../shared/widgets/info_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Elif-Ba Eğitim'),
      ),
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FadeSlideIn(
                  delay: const Duration(milliseconds: 100),
                  child: Text(
                    'Kur\'an harflerini düzenli ve keyifli şekilde öğren.',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppColors.muted,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: FadeSlideIn(
                    delay: const Duration(milliseconds: 200),
                    child: GridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 1.05,
                      children: [
                        _HomeNavCard(
                          title: 'Harfler',
                          subtitle: 'Arapça harfleri keşfet',
                          icon: Icons.grid_view_rounded,
                          onTap: () => context.goNamed(AppRoute.letters.name),
                        ),
                        _HomeNavCard(
                          title: 'Dersler',
                          subtitle: 'Aşama aşama ilerle',
                          icon: Icons.menu_book_rounded,
                          onTap: () => context.goNamed(AppRoute.lessons.name),
                        ),
                        _HomeNavCard(
                          title: 'Alıştırma',
                          subtitle: 'Günlük tekrar yap',
                          icon: Icons.record_voice_over,
                          onTap: () => context.goNamed(AppRoute.practice.name),
                        ),
                        _HomeNavCard(
                          title: 'İlerleme',
                          subtitle: 'İstatistiklerini gör',
                          icon: Icons.insights_rounded,
                          onTap: () => context.goNamed(AppRoute.progress.name),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                FadeSlideIn(
                  delay: const Duration(milliseconds: 300),
                  child: InfoCard(
                    icon: Icons.lightbulb_rounded,
                    title: 'Günün İpucu',
                    subtitle:
                        'Her harfi 5 dakika tekrar etmek, kalıcı öğrenmeyi hızlandırır.',
                    accentColor: AppColors.secondary,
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

class _HomeNavCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _HomeNavCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InfoCard(
      onTap: onTap,
      icon: icon,
      title: title,
      subtitle: subtitle,
      accentColor: AppColors.primary,
      child: Align(
        alignment: Alignment.centerRight,
        child: Text(
          'Başla →',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
