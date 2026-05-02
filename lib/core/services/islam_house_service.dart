import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:maktaba/features/library/data/models/book_model.dart';

class IslamHouseService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://api3.islamhouse.com/v3',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  String get _apiKey => dotenv.get('ISLAMHOUSE_API_KEY', fallback: 'paV29H2gm56kvLPy');

  /// Fetches a list of books from IslamHouse.
  /// [page] is the page number.
  /// [limit] is the number of items per page (max 50).
  /// [lang] is the interface language (default 'en').
  /// [slang] is the source language (default 'en').
  Future<List<BookModel>> fetchBooks({
    int page = 1,
    int limit = 25,
    String lang = 'en',
    String slang = 'en',
  }) async {
    try {
      final response = await _dio.get(
        '/$_apiKey/main/books/$lang/$slang/$page/$limit/json',
      );

      if (response.statusCode == 200) {
        final List<dynamic> items = response.data['data'];
        return items.map((item) => _mapJsonToBookModel(item)).toList();
      } else {
        throw Exception('Failed to fetch books: ${response.statusMessage}');
      }
    } catch (e) {
      throw Exception('Error fetching books from IslamHouse: $e');
    }
  }

  BookModel _mapJsonToBookModel(Map<String, dynamic> json) {
    final attachments = json['attachments'] as List<dynamic>?;
    String? pdfUrl;
    
    if (attachments != null && attachments.isNotEmpty) {
      // Find the first PDF attachment
      final pdfAttachment = attachments.firstWhere(
        (a) => a['extension_type'] == 'PDF',
        orElse: () => attachments.first,
      );
      pdfUrl = pdfAttachment['url'];
    }

    final List<dynamic>? authors = json['prepared_by'];
    String authorName = 'Unknown Author';
    if (authors != null && authors.isNotEmpty) {
      authorName = authors.map((a) => a['title'] ?? 'Unknown').join(', ');
    }

    return BookModel(
      id: json['id'].toString(),
      title: json['title'] ?? 'No Title',
      author: authorName,
      category: 'general', // Default category, can be refined based on categories in JSON
      pdfUrl: pdfUrl,
      description: json['description'] ?? json['full_description'],
      addedDate: DateTime.fromMillisecondsSinceEpoch((json['add_date'] ?? 0) * 1000),
      arabicTitle: json['locales'] != null && (json['locales'] as List).isNotEmpty 
          ? json['locales'][0]['title'] 
          : null,
      // Total pages not available in main list, usually requires single item fetch or reading the PDF
      totalPages: 0, 
    );
  }
}
