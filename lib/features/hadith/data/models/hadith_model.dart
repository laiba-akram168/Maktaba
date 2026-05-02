class HadithModel {
  final String id;
  final String arabic;
  final String english;
  final String bookName;
  final String? grade;
  final int? chapterNumber;
  final String? chapterName;

  const HadithModel({
    required this.id,
    required this.arabic,
    required this.english,
    required this.bookName,
    this.grade,
    this.chapterNumber,
    this.chapterName,
  });

  factory HadithModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? json['hadith'] ?? json;

    String extractBook(dynamic b) {
      if (b == null) return 'Hadith';
      if (b is String) return b;
      if (b is Map)
        return b['bookName'] ?? b['name'] ?? b['collection'] ?? 'Hadith';
      return b.toString();
    }

    return HadithModel(
      id: (data['id'] ?? data['hadithNumber'] ?? data['hadith_number'] ?? '')
          .toString(),
      arabic: data['hadith_arabic'] ??
          data['hadithArabic'] ??
          data['hadith'] ??
          data['arabic'] ??
          data['ar'] ??
          '',
      english: data['hadith_english'] ??
          data['hadithEnglish'] ??
          data['english'] ??
          data['englishText'] ??
          data['en'] ??
          '',
      bookName:
          extractBook(data['book'] ?? data['bookName'] ?? data['collection']),
      grade: data['grade'] ?? data['status'],
      chapterNumber:
          data['chapterNumber'] is int ? data['chapterNumber'] : null,
      chapterName: data['chapterEnglish'] ??
          data['chapterName'] ??
          data['chapter']?['chapterEnglish'],
    );
  }

  bool get isSahih => grade?.toLowerCase().contains('sahih') ?? false;
  bool get isHasan => grade?.toLowerCase().contains('hasan') ?? false;
  String get hadithNumber => id;
}
