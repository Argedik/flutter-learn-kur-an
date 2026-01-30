/// Dummy ders listesini zorluk rozetleriyle gösterir.
import 'package:flutter/material.dart';

import '../../app/constants/app_colors.dart';
import '../../data/dummy_data.dart';
import '../../data/models/lesson.dart';
import '../../shared/widgets/app_background.dart';
import '../../shared/widgets/info_card.dart';
import '../../shared/widgets/loading_placeholder.dart';
import '../../shared/widgets/section_header.dart';

class LessonsScreen extends StatelessWidget {
  const LessonsScreen({super.key});

  Color _difficultyColor(LessonDifficulty difficulty) {
    switch (difficulty) {
      case LessonDifficulty.easy:
        return AppColors.success;
      case LessonDifficulty.medium:
        return AppColors.warning;
      case LessonDifficulty.hard:
        return AppColors.danger;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dersler'),
      ),
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: 'Ders Planı'),
                const SizedBox(height: 16),
                Expanded(
                  child: FutureBuilder<List<Lesson>>(
                    future: DummyData.loadLessons(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const SingleChildScrollView(
                          child: LoadingPlaceholder(itemCount: 3),
                        );
                      }

                      final lessons = snapshot.data ?? DummyData.lessons;

                      return ListView.separated(
                        itemCount: lessons.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final lesson = lessons[index];
                          final difficultyColor =
                              _difficultyColor(lesson.difficulty);
                          final letterNames = lesson.letterIds
                              .map((id) => DummyData.letterById(id)?.titleTr)
                              .whereType<String>()
                              .join(', ');

                          return InfoCard(
                            icon: Icons.menu_book_rounded,
                            title: lesson.title,
                            subtitle:
                                'Harfler: ${letterNames.isEmpty ? '—' : letterNames}',
                            accentColor: difficultyColor,
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Chip(
                                label: Text(lesson.difficulty.labelTr),
                                backgroundColor:
                                    difficultyColor.withOpacity(0.15),
                                side: BorderSide(color: difficultyColor),
                              ),
                            ),
                          );
                        },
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
