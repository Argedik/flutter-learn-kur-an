/// Harf modelini ve Elif-Ba bilgilerini taşır.
class Letter {
  final String id;
  final String arabicChar;
  final String latinHint;
  final String titleTr;
  final String descriptionTr;
  final List<String> exampleSyllables;

  const Letter({
    required this.id,
    required this.arabicChar,
    required this.latinHint,
    required this.titleTr,
    required this.descriptionTr,
    required this.exampleSyllables,
  });
}
