import 'package:hive/hive.dart';

part 'book_model.g.dart';

@HiveType(typeId: 0)
class BookModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final String author;
  @HiveField(3)
  final String category; // fiqh|hadith|tafsir|seerah|aqeedah|tasawwuf
  @HiveField(4)
  final String? pdfUrl;
  @HiveField(5)
  final String? coverColor; // hex
  @HiveField(6)
  final String? arabicTitle;
  @HiveField(7)
  int currentPage;
  @HiveField(8)
  final int totalPages;
  @HiveField(9)
  bool isRead;
  @HiveField(10)
  bool isFavorite;
  @HiveField(11)
  final DateTime addedDate;
  @HiveField(12)
  final String? description;
  @HiveField(13)
  List<String> moods; // e.g. ['2am','slow-burn']
  @HiveField(14)
  int? userRating; // 1-5
  @HiveField(15)
  String? notes;
  @HiveField(16)
  final String? language;
  @HiveField(17)
  final String? thumbnailUrl;

  BookModel({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    this.pdfUrl,
    this.coverColor,
    this.arabicTitle,
    this.currentPage = 0,
    this.totalPages = 0,
    this.isRead = false,
    this.isFavorite = false,
    required this.addedDate,
    this.description,
    this.moods = const [],
    this.userRating,
    this.notes,
    this.language,
    this.thumbnailUrl,
  });

  double get progress => totalPages > 0 ? currentPage / totalPages : 0.0;

  BookModel copyWith({
    int? currentPage,
    bool? isRead,
    bool? isFavorite,
    String? notes,
    int? userRating,
    String? pdfUrl,
  }) =>
      BookModel(
        id: id,
        title: title,
        author: author,
        category: category,
        pdfUrl: pdfUrl ?? this.pdfUrl,
        coverColor: coverColor,
        arabicTitle: arabicTitle,
        currentPage: currentPage ?? this.currentPage,
        totalPages: totalPages,
        isRead: isRead ?? this.isRead,
        isFavorite: isFavorite ?? this.isFavorite,
        addedDate: addedDate,
        description: description,
        moods: moods,
        userRating: userRating ?? this.userRating,
        notes: notes ?? this.notes,
        language: language ?? this.language,
        thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      );
}
