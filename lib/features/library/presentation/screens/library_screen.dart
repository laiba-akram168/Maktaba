import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:maktaba/features/library/presentation/screens/islam_house_explorer_screen.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/route_names.dart';
import '../providers/library_provider.dart';
import '../providers/islam_house_provider.dart';
import '../../data/models/book_model.dart';

class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final books = ref.watch(libraryProvider);
    final selectedCategory = ref.watch(categoryFilterProvider);

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text(
          'Library',
          style: TextStyle(fontFamily: 'Amiri', fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.explore_outlined, color: AppColors.gold),
            onPressed: () => context.push(RouteNames.islamHouseExplorer),
            tooltip: 'Explore IslamHouse',
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(ref),
          _buildCategoryFilter(ref, selectedCategory),
          const SizedBox(height: 16),
          _buildFeaturedSection(context, ref),
          Expanded(
            child: books.isEmpty
                ? _buildEmptyState()
                : _buildBookGrid(context, books),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedSection(BuildContext context, WidgetRef ref) {
    final featuredBooksAsync = ref.watch(islamHouseBooksProvider(1));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Featured from IslamHouse',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              TextButton(
                onPressed: () => context.push(RouteNames.islamHouseExplorer),
                child: const Text('See All',
                    style: TextStyle(color: AppColors.gold, fontSize: 12)),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 180,
          child: featuredBooksAsync.when(
            data: (books) => ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: books.take(5).length,
              itemBuilder: (ctx, i) {
                final book = books[i];
                return _FeaturedBookCard(book: book);
              },
            ),
            loading: () => const Center(
                child: CircularProgressIndicator(
                    color: AppColors.gold, strokeWidth: 2)),
            error: (err, _) => const SizedBox.shrink(),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar(WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: TextField(
        onChanged: (val) => ref.read(searchQueryProvider.notifier).state = val,
        decoration: InputDecoration(
          hintText: 'Search books, authors...',
          prefixIcon: const Icon(Icons.search, color: AppColors.muted),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
        ),
      ),
    );
  }

  Widget _buildCategoryFilter(WidgetRef ref, String selected) {
    final categories = ['all', 'quran', 'hadith', 'tafsir', 'seerah', 'fiqh'];
    return SizedBox(
      height: 40,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (ctx, i) {
          final cat = categories[i];
          final isSelected = cat == selected;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(cat.toUpperCase()),
              selected: isSelected,
              onSelected: (val) =>
                  ref.read(categoryFilterProvider.notifier).state = cat,
              backgroundColor: Colors.white,
              selectedColor: AppColors.gold.withOpacity(0.2),
              checkmarkColor: AppColors.gold,
              labelStyle: TextStyle(
                fontSize: 10,
                color: isSelected ? AppColors.gold : AppColors.muted,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),
              side: BorderSide(
                color: isSelected ? AppColors.gold : AppColors.border,
                width: 0.5,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.auto_stories_outlined,
              size: 64, color: AppColors.muted.withOpacity(0.5)),
          const SizedBox(height: 16),
          const Text(
            'No books found',
            style:
                TextStyle(color: AppColors.muted, fontWeight: FontWeight.bold),
          ),
          TextButton(
            onPressed: () {},
            child: const Text('Clear Filters',
                style: TextStyle(color: AppColors.gold)),
          ),
        ],
      ),
    );
  }

  Widget _buildBookGrid(BuildContext context, dynamic books) {
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 24,
        childAspectRatio: 0.65,
      ),
      itemCount: books.length,
      itemBuilder: (ctx, i) {
        final book = books[i];
        return GestureDetector(
          onTap: () => context.go('/book/${book.id}'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: _parseColor(book.coverColor),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      book.arabicTitle ?? '',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'Amiri',
                        fontSize: 20,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                book.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: AppColors.ink,
                ),
              ),
              Text(
                book.author,
                style: const TextStyle(color: AppColors.muted, fontSize: 11),
              ),
              const SizedBox(height: 4),
              ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: LinearProgressIndicator(
                  value: book.currentPage / book.totalPages,
                  backgroundColor: AppColors.border,
                  valueColor: const AlwaysStoppedAnimation(AppColors.gold),
                  minHeight: 2,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Color _parseColor(String? hex) {
    if (hex == null) return AppColors.parchment;
    final c = hex.replaceAll('#', '');
    return Color(int.parse('FF$c', radix: 16));
  }
}

class _FeaturedBookCard extends ConsumerWidget {
  final BookModel book;
  const _FeaturedBookCard({required this.book});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.parchment,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 2)),
                ],
              ),
              child: Stack(
                children: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        book.arabicTitle ?? book.title,
                        textAlign: TextAlign.center,
                        style:
                            const TextStyle(fontFamily: 'Amiri', fontSize: 14),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 4,
                    right: 4,
                    child: CircleAvatar(
                      radius: 14,
                      backgroundColor: AppColors.gold,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: const Icon(Icons.add,
                            color: Colors.white, size: 16),
                        onPressed: () async {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text('Downloading ${book.title}...')),
                          );
                          final path = await ref
                              .read(bookDownloadServiceProvider)
                              .downloadBook(book);
                          if (path != null) {
                            final localBook = book.copyWith(pdfUrl: path);
                            await ref
                                .read(libraryNotifierProvider.notifier)
                                .addBook(localBook);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content:
                                      Text('${book.title} added to library')),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Failed to download book')),
                            );
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            book.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
          ),
          Text(
            book.author,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: AppColors.muted, fontSize: 9),
          ),
        ],
      ),
    );
  }
}
