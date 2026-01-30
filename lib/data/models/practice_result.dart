/// Alıştırma sonucunu saklayan model.
class PracticeResult {
  final DateTime date;
  final String letterId;
  final int attemptCount;
  final int correctCount;

  const PracticeResult({
    required this.date,
    required this.letterId,
    required this.attemptCount,
    required this.correctCount,
  });
}
