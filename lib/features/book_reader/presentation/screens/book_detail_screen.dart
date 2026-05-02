import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_names.dart';
import '../../../../shared/widgets/ornament_divider.dart';
import '../../../library/presentation/providers/library_provider.dart';

class BookDetailScreen extends ConsumerWidget {
  final String bookId;
  const BookDetailScreen({super.key, required this.bookId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final library = ref.watch(libraryProvider);
    final book = library.firstWhere((b) => b.id == bookId, orElse: () => throw 'Book not found');

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(book.isFavorite ? Icons.favorite : Icons.favorite_border, 
              color: AppColors.rust),
            onPressed: () => ref.read(libraryNotifierProvider.notifier).toggleFavorite(bookId),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          // Book Cover
          Center(
            child: Container(
              width: 160, height: 240,
              decoration: BoxDecoration(
                color: Color(int.parse(book.coverColor?.replaceAll('#', 'FF') ?? 'FFE8D8B8', radix: 16)),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 20, offset: Offset(0, 10))],
              ),
              child: Center(
                child: Text(book.arabicTitle ?? '', 
                  style: const TextStyle(fontFamily: 'Amiri', fontSize: 24, color: Colors.black38)),
              ),
            ),
          ),
          const SizedBox(height: 32),
          Text(book.title, style: const TextStyle(fontFamily: 'Amiri', fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.ink), textAlign: TextAlign.center),
          Text('By ${book.author}', style: const TextStyle(fontSize: 16, color: AppColors.muted)),
          const SizedBox(height: 20),
          const OrnamentDivider(),
          const SizedBox(height: 20),
          
          // Stats Row
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            _statItem('Pages', '${book.totalPages}'),
            _statItem('Category', book.category.toUpperCase()),
            _statItem('Progress', '${(book.progress * 100).round()}%'),
          ]),
          
          const SizedBox(height: 32),
          Text('Description', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.ink)),
          const SizedBox(height: 12),
          Text(book.description ?? 'No description available for this classic work.', 
            style: const TextStyle(fontSize: 14, color: AppColors.ink, height: 1.6)),
          
          const SizedBox(height: 48),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.ink,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onPressed: () {
                if (book.pdfUrl != null) {
                  context.push('${RouteNames.pdfReader}?url=${Uri.encodeComponent(book.pdfUrl!)}&title=${Uri.encodeComponent(book.title)}');
                }
              },
              child: const Text('Read Now', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _statItem(String label, String value) {
    return Column(children: [
      Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.gold)),
      Text(label, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
    ]);
  }
}
