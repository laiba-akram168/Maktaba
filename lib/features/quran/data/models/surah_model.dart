class SurahModel {
  final int number;
  final String nameArabic;
  final String nameEnglish;
  final String nameMeaning;
  final int verseCount;
  final String revelationType; // Meccan | Medinan
  final String audioUrl;

  const SurahModel({
    required this.number,
    required this.nameArabic,
    required this.nameEnglish,
    required this.nameMeaning,
    required this.verseCount,
    required this.revelationType,
    required this.audioUrl,
  });
}
