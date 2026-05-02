class Ayah {
  final int number;
  final int surahNumber;
  final String text;
  final String? textSimplified;
  final String? translation;

  const Ayah({
    required this.number,
    required this.surahNumber,
    required this.text,
    this.textSimplified,
    this.translation,
  });

  @override
  String toString() =>
      'Ayah(number: $number, surahNumber: $surahNumber, text: ${text.substring(0, 50)}...)';
}
