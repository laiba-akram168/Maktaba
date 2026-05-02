import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/services/islam_house_service.dart';
import '../../data/models/book_model.dart';

final islamHouseServiceProvider = Provider((ref) => IslamHouseService());

final islamHouseBooksProvider = FutureProvider.family<List<BookModel>, int>((ref, page) async {
  final service = ref.watch(islamHouseServiceProvider);
  return service.fetchBooks(page: page, limit: 20);
});

final islamHouseSearchQueryProvider = StateProvider<String>((ref) => '');

// We can add a search provider later if needed
