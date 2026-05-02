// lib/features/quran/presentation/providers/quran_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran/quran.dart' as quran;
import '../../data/models/surah_model.dart';

final surahListProvider = Provider<List<SurahModel>>((ref) {
  return List.generate(114, (i) {
    final n = i + 1;
    return SurahModel(
      number: n,
      nameArabic: quran.getSurahName(n),
      nameEnglish: quran.getSurahNameEnglish(n),
      nameMeaning: quran.getSurahNameEnglish(n),
      verseCount: quran.getVerseCount(n),
      revelationType: quran.getPlaceOfRevelation(n),
      audioUrl: quran.getSurahURL(n),
    );
  });
});

final selectedSurahProvider = StateProvider<int>((ref) => 1);

final surahAyahsProvider = Provider.family<List<String>, int>((ref, surahNum) {
  return List.generate(quran.getVerseCount(surahNum),
      (i) => quran.getVerse(surahNum, i + 1, verseEndSymbol: true));
});

final dailyAyahProvider = Provider<Map<String, String>>((ref) {
  final dayOfYear =
      DateTime.now().difference(DateTime(DateTime.now().year)).inDays;
  final surah = (dayOfYear % 114) + 1;
  final ayah = (dayOfYear % quran.getVerseCount(surah)) + 1;
  return {
    'arabic': quran.getVerse(surah, ayah),
    'surah': quran.getSurahNameEnglish(surah),
    'ayahNum': '$surah:$ayah',
  };
});
