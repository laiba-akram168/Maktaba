class ApiEndpoints {
  ApiEndpoints._();

  // Quran — FREE, no key
  static const String quranBase = 'https://api.alquran.cloud/v1';
  static String surahList() => '$quranBase/surah';
  static String surahDetail(int n) => '$quranBase/surah/$n';
  static String surahTrans(int n) => '$quranBase/surah/$n/en.asad';
  static String ayahAudio(int ref) => '$quranBase/ayah/$ref/ar.alafasy';

  // Hadith — Permanent GitHub CDN (Sahih Muslim)
  static const String hadithBase = 'https://cdn.jsdelivr.net/gh/fawazahmed0/hadith-api@1/editions';
  static String randomHadith(int index) => '$hadithBase/eng-muslim/$index.json';
  static String randomHadithAr(int index) => '$hadithBase/ara-muslim/$index.json';
  static String hadithByBook(String book, int page) =>
      '$hadithBase/hadiths/$book?page=$page&limit=20';

  // Sunnah.com — FREE key (request on GitHub)
  static const String sunnahBase = 'https://api.sunnah.com/v1';
  static const String sunnahRandom = '$sunnahBase/hadiths/random';

  // Prayer Times — FREE, no key
  static const String aladhanBase = 'https://api.aladhan.com/v1';
  static String prayerByCity(String city, String country, {int method = 1}) =>
      '$aladhanBase/timingsByCity?city=$city&country=$country&method=$method';
  static String prayerByCoords(double lat, double lng, {int method = 1}) =>
      '$aladhanBase/timings?latitude=$lat&longitude=$lng&method=$method';
}
