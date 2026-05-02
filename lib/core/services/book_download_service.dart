import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:maktaba/features/library/data/models/book_model.dart';

class BookDownloadService {
  final Dio _dio = Dio();

  Future<String?> downloadBook(
    BookModel book, {
    void Function(int count, int total)? onProgress,
  }) async {
    if (book.pdfUrl == null) return null;

    try {
      final directory = await getApplicationDocumentsDirectory();
      final booksDir = Directory('${directory.path}/books');
      if (!await booksDir.exists()) {
        await booksDir.create(recursive: true);
      }

      final fileName = '${book.id}.pdf';
      final filePath = '${booksDir.path}/$fileName';

      await _dio.download(
        book.pdfUrl!,
        filePath,
        onReceiveProgress: onProgress,
      );

      return filePath;
    } catch (e) {
      print('Error downloading book ${book.title}: $e');
      return null;
    }
  }

  /// Downloads multiple books in a batch.
  Future<List<String?>> downloadMultipleBooks(
    List<BookModel> books, {
    void Function(int bookIndex, int count, int total)? onBookProgress,
  }) async {
    final List<String?> downloadedPaths = [];
    for (int i = 0; i < books.length; i++) {
      final path = await downloadBook(
        books[i],
        onProgress: (count, total) {
          if (onBookProgress != null) {
            onBookProgress(i, count, total);
          }
        },
      );
      downloadedPaths.add(path);
    }
    return downloadedPaths;
  }
}
