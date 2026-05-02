import 'dart:io';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfReaderScreen extends StatefulWidget {
  final String pdfUrl;
  final String title;

  const PdfReaderScreen({
    super.key,
    required this.pdfUrl,
    required this.title,
  });

  @override
  State<PdfReaderScreen> createState() => _PdfReaderScreenState();
}

class _PdfReaderScreenState extends State<PdfReaderScreen> {
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final isLocal = widget.pdfUrl.startsWith('/') || widget.pdfUrl.contains(':\\');

    return Scaffold(
      backgroundColor: AppColors.inkDark,
      appBar: AppBar(
        backgroundColor: AppColors.ink,
        foregroundColor: Colors.white,
        title: Text(
          widget.title.isEmpty ? 'Reading' : widget.title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_border, color: AppColors.gold),
            onPressed: () {
              _pdfViewerKey.currentState?.openBookmarkView();
            },
          ),
        ],
      ),
      body: isLocal
          ? SfPdfViewer.file(
              File(widget.pdfUrl),
              key: _pdfViewerKey,
              pageLayoutMode: PdfPageLayoutMode.continuous,
              scrollDirection: PdfScrollDirection.vertical,
            )
          : SfPdfViewer.network(
              widget.pdfUrl,
              key: _pdfViewerKey,
              pageLayoutMode: PdfPageLayoutMode.continuous,
              scrollDirection: PdfScrollDirection.vertical,
            ),
    );
  }
}
