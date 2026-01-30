/// Ders modelini ve zorluk seviyelerini tanımlar.

enum LessonDifficulty { easy, medium, hard }

extension LessonDifficultyX on LessonDifficulty {
  String get labelTr {
    switch (this) {
      case LessonDifficulty.easy:
        return 'Kolay';
      case LessonDifficulty.medium:
        return 'Orta';
      case LessonDifficulty.hard:
        return 'Zor';
    }
  }
}

class Lesson {
  final String id;
  final String title;
  final List<String> letterIds;
  final LessonDifficulty difficulty;

  const Lesson({
    required this.id,
    required this.title,
    required this.letterIds,
    required this.difficulty,
  });
}
