import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/book_download_service.dart';
import '../providers/islam_house_provider.dart';
import '../providers/library_provider.dart';
import '../../data/models/book_model.dart';

final bookDownloadServiceProvider = Provider((ref) => BookDownloadService());

class IslamHouseExplorerScreen extends ConsumerStatefulWidget {
  const IslamHouseExplorerScreen({super.key});

  @override
  ConsumerState<IslamHouseExplorerScreen> createState() => _IslamHouseExplorerScreenState();
}

class _IslamHouseExplorerScreenState extends ConsumerState<IslamHouseExplorerScreen> {
  int _currentPage = 1;

  @override
  Widget build(BuildContext context) {
    final booksAsync = ref.watch(islamHouseBooksProvider(_currentPage));

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text(
          'IslamHouse Explorer',
          style: TextStyle(fontFamily: 'Amiri', fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          TextButton.icon(
            onPressed: () => _showBulkDownloadDialog(context),
            icon: const Icon(Icons.cloud_download_outlined, color: AppColors.gold),
            label: const Text('Bulk Import', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              'Browse and download premium Islamic literature directly from IslamHouse.com',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.muted, fontSize: 13),
            ),
          ),
          Expanded(
            child: booksAsync.when(
              data: (books) => _buildBookGrid(books),
              loading: () => const Center(child: CircularProgressIndicator(color: AppColors.gold)),
              error: (err, stack) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 48, color: Colors.redAccent),
                    const SizedBox(height: 16),
                    Text('Failed to load books: $err'),
                    ElevatedButton(
                      onPressed: () => ref.refresh(islamHouseBooksProvider(_currentPage)),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          ),
          _buildPagination(),
        ],
      ),
    );
  }

  Widget _buildBookGrid(List<BookModel> books) {
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 24,
        childAspectRatio: 0.6,
      ),
      itemCount: books.length,
      itemBuilder: (ctx, i) {
        final book = books[i];
        return _BookCard(book: book);
      },
    );
  }

  Widget _buildPagination() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: _currentPage > 1 ? () => setState(() => _currentPage--) : null,
          ),
          Text('Page $_currentPage', style: const TextStyle(fontWeight: FontWeight.bold)),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: () => setState(() => _currentPage++),
          ),
        ],
      ),
    );
  }

  void _showBulkDownloadDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => _BulkDownloadDialog(),
    );
  }
}

class _BulkDownloadDialog extends ConsumerStatefulWidget {
  @override
  ConsumerState<_BulkDownloadDialog> createState() => _BulkDownloadDialogState();
}

class _BulkDownloadDialogState extends ConsumerState<_BulkDownloadDialog> {
  String _currentTitle = 'Starting...';
  double _progress = 0;
  bool _isFinished = false;

  @override
  void initState() {
    super.initState();
    _startImport();
  }

  Future<void> _startImport() async {
    await ref.read(libraryNotifierProvider.notifier).importBooksFromIslamHouse(
          limit: 10,
          onProgress: (title, progress) {
            if (mounted) {
              setState(() {
                _currentTitle = title;
                _progress = progress;
              });
            }
          },
        );
    if (mounted) {
      setState(() => _isFinished = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(_isFinished ? 'Import Complete' : 'Bulk Importing...', style: const TextStyle(fontFamily: 'Amiri')),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!_isFinished) ...[
            const CircularProgressIndicator(color: AppColors.gold),
            const SizedBox(height: 20),
            Text(_currentTitle, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: _progress, color: AppColors.gold, backgroundColor: AppColors.border),
          ] else
            const Icon(Icons.check_circle_outline, color: Colors.green, size: 64),
        ],
      ),
      actions: [
        if (_isFinished)
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close', style: TextStyle(color: AppColors.gold)),
          ),
      ],
    );
  }
}

class _BookCard extends ConsumerStatefulWidget {
  final BookModel book;
  const _BookCard({required this.book});

  @override
  ConsumerState<_BookCard> createState() => _BookCardState();
}

class _BookCardState extends ConsumerState<_BookCard> {
  double? _downloadProgress;
  bool _isDownloading = false;

  Future<void> _handleDownload() async {
    setState(() {
      _isDownloading = true;
      _downloadProgress = 0;
    });

    final downloader = ref.read(bookDownloadServiceProvider);
    final path = await downloader.downloadBook(
      widget.book,
      onProgress: (count, total) {
        if (total > 0) {
          setState(() => _downloadProgress = count / total);
        }
      },
    );

    if (path != null) {
      // Add to local library with the local path
      final localBook = widget.book.copyWith(pdfUrl: path);
      await ref.read(libraryNotifierProvider.notifier).addBook(localBook);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${widget.book.title} added to library')),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to download book')),
        );
      }
    }

    if (mounted) {
      setState(() {
        _isDownloading = false;
        _downloadProgress = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isAlreadyInLibrary = ref.watch(libraryProvider).any((b) => b.id == widget.book.id);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.parchment,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 4)),
              ],
            ),
            child: Stack(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      widget.book.arabicTitle ?? widget.book.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontFamily: 'Amiri', fontSize: 16, color: AppColors.ink),
                    ),
                  ),
                ),
                if (_isDownloading)
                  Container(
                    color: Colors.black45,
                    child: Center(
                      child: CircularProgressIndicator(
                        value: _downloadProgress,
                        color: AppColors.gold,
                      ),
                    ),
                  ),
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: FloatingActionButton.small(
                    heroTag: widget.book.id,
                    onPressed: isAlreadyInLibrary || _isDownloading ? null : _handleDownload,
                    backgroundColor: isAlreadyInLibrary ? Colors.green : AppColors.gold,
                    child: Icon(
                      isAlreadyInLibrary ? Icons.check : Icons.download_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          widget.book.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        ),
        Text(
          widget.book.author,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: AppColors.muted, fontSize: 10),
        ),
      ],
    );
  }
}
