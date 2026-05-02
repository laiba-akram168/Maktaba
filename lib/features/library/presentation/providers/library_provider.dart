import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/services/islam_house_service.dart';
import '../../../../core/services/book_download_service.dart';
import '../../data/models/book_model.dart';

const _uuid = Uuid();

final libraryBoxProvider =
    Provider<Box<BookModel>>((ref) => Hive.box<BookModel>('books'));

final categoryFilterProvider = StateProvider<String>((ref) => 'all');
final searchQueryProvider = StateProvider<String>((ref) => '');

final libraryProvider = Provider<List<BookModel>>((ref) {
  final box = ref.watch(libraryBoxProvider);
  final category = ref.watch(categoryFilterProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase();

  var books = box.values.toList();

  if (category != 'all') {
    books = books.where((b) => b.category == category).toList();
  }
  if (query.isNotEmpty) {
    books = books
        .where((b) =>
            b.title.toLowerCase().contains(query) ||
            b.author.toLowerCase().contains(query))
        .toList();
  }
  books.sort((a, b) => b.addedDate.compareTo(a.addedDate));
  return books;
});

final currentlyReadingProvider = Provider<List<BookModel>>((ref) {
  final box = ref.watch(libraryBoxProvider);
  return box.values.where((b) => !b.isRead && b.currentPage > 0).toList();
});

final readBooksProvider = Provider<List<BookModel>>((ref) {
  final box = ref.watch(libraryBoxProvider);
  return box.values.where((b) => b.isRead).toList();
});

class LibraryNotifier extends Notifier<void> {
  @override
  void build() {}

  Box<BookModel> get _box => Hive.box<BookModel>('books');

  Future<void> addBook(BookModel book) async {
    await _box.put(book.id, book);
  }

  Future<void> updateProgress(String bookId, int page) async {
    final book = _box.get(bookId);
    if (book == null) return;
    book.currentPage = page;
    await book.save();
  }

  Future<void> markAsRead(String bookId) async {
    final book = _box.get(bookId);
    if (book == null) return;
    book.isRead = true;
    await book.save();
  }

  Future<void> toggleFavorite(String bookId) async {
    final book = _box.get(bookId);
    if (book == null) return;
    book.isFavorite = !book.isFavorite;
    await book.save();
  }

  Future<void> deleteBook(String bookId) async {
    await _box.delete(bookId);
  }

  Future<void> clearAll() async {
    await _box.clear();
  }

  Future<void> importBooksFromIslamHouse({
    int limit = 10,
    void Function(String title, double progress)? onProgress,
  }) async {
    final islamHouseService = IslamHouseService();
    final downloadService = BookDownloadService();

    try {
      final books = await islamHouseService.fetchBooks(limit: limit);
      for (final book in books) {
        if (onProgress != null) onProgress(book.title, 0);

        final path = await downloadService.downloadBook(
          book,
          onProgress: (count, total) {
            if (onProgress != null && total > 0) {
              onProgress(book.title, count / total);
            }
          },
        );

        if (path != null) {
          // Check if already exists
          if (!_box.containsKey(book.id)) {
            await _box.put(book.id, book);
          }
        }
      }
    } catch (e) {
      print('Error during bulk import: $e');
    }
  }
}

final libraryNotifierProvider =
    NotifierProvider<LibraryNotifier, void>(LibraryNotifier.new);
