/// Uygulama prototipi için yerel dummy veri sağlayıcısı.
import 'models/letter.dart';
import 'models/lesson.dart';
import 'models/practice_result.dart';

class DummyData {
  static const List<Letter> letters = [
    Letter(
      id: 'elif',
      arabicChar: 'ا',
      latinHint: 'a',
      titleTr: 'Elif',
      descriptionTr: 'Elif harfi dik bir çizgi gibidir ve genellikle "a" sesiyle ilişkilendirilir.',
      exampleSyllables: ['اَ', 'اِ', 'اُ'],
    ),
    Letter(
      id: 'be',
      arabicChar: 'ب',
      latinHint: 'b',
      titleTr: 'Be',
      descriptionTr: 'Be harfi tek noktalıdır ve dudaklardan çıkan "b" sesini temsil eder.',
      exampleSyllables: ['بَ', 'بِ', 'بُ'],
    ),
    Letter(
      id: 'te',
      arabicChar: 'ت',
      latinHint: 't',
      titleTr: 'Te',
      descriptionTr: 'Te harfi iki noktaya sahiptir ve "t" sesini verir.',
      exampleSyllables: ['تَ', 'تِ', 'تُ'],
    ),
    Letter(
      id: 'peltek-se',
      arabicChar: 'ث',
      latinHint: 's',
      titleTr: 'Peltek Se',
      descriptionTr: 'Peltek Se, dilin dişlere değdiği yumuşak bir "s" sesi çıkarır.',
      exampleSyllables: ['ثَ', 'ثِ', 'ثُ'],
    ),
    Letter(
      id: 'cim',
      arabicChar: 'ج',
      latinHint: 'c',
      titleTr: 'Cim',
      descriptionTr: 'Cim harfi "c" sesini taşır ve ortasında bir nokta bulunur.',
      exampleSyllables: ['جَ', 'جِ', 'جُ'],
    ),
    Letter(
      id: 'ha',
      arabicChar: 'ح',
      latinHint: 'h',
      titleTr: 'Ha',
      descriptionTr: 'Ha harfi boğazdan gelen yumuşak bir "h" sesidir.',
      exampleSyllables: ['حَ', 'حِ', 'حُ'],
    ),
  ];

  static const List<Lesson> lessons = [
    Lesson(
      id: 'ders-1',
      title: 'Başlangıç: Elif & Be',
      letterIds: ['elif', 'be'],
      difficulty: LessonDifficulty.easy,
    ),
    Lesson(
      id: 'ders-2',
      title: 'İnce Sesler',
      letterIds: ['te', 'peltek-se'],
      difficulty: LessonDifficulty.medium,
    ),
    Lesson(
      id: 'ders-3',
      title: 'Karma Alıştırma',
      letterIds: ['elif', 'be', 'te', 'peltek-se', 'cim'],
      difficulty: LessonDifficulty.hard,
    ),
  ];

  static final List<PracticeResult> practiceResults = [
    PracticeResult(
      date: DateTime.now().subtract(const Duration(days: 1)),
      letterId: 'be',
      attemptCount: 12,
      correctCount: 9,
    ),
    PracticeResult(
      date: DateTime.now().subtract(const Duration(days: 2)),
      letterId: 'te',
      attemptCount: 8,
      correctCount: 5,
    ),
    PracticeResult(
      date: DateTime.now().subtract(const Duration(days: 3)),
      letterId: 'elif',
      attemptCount: 10,
      correctCount: 8,
    ),
  ];

  static Letter? letterById(String id) {
    for (final letter in letters) {
      if (letter.id == id) {
        return letter;
      }
    }
    return null;
  }

  static Future<List<Lesson>> loadLessons() async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    return lessons;
  }
}
