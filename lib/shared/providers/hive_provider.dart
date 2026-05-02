import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../features/library/data/models/book_model.dart';
import '../../features/loans/data/models/loan_model.dart';

import '../../features/library/presentation/providers/library_provider.dart';

final hiveInitProvider = FutureProvider<void>((ref) async {
  debugPrint('--- Hive Initialization Started ---');

  try {
    await Hive.initFlutter();

    // Register Adapters
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(BookModelAdapter());
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(LoanModelAdapter());

    debugPrint('Opening Hive Boxes...');
    // Open boxes in parallel
    await Future.wait([
      Hive.openBox<BookModel>('books'),
      Hive.openBox<LoanModel>('loans'),
    ]).timeout(const Duration(seconds: 15));

    debugPrint('Checking for legacy data cleanup...');
    final settingsBox = await Hive.openBox('settings');
    final isCleared = settingsBox.get('library_cleared_v2', defaultValue: false);
    
    if (!isCleared) {
      debugPrint('Performing one-time clear of hardcoded books...');
      await Hive.box<BookModel>('books').clear();
      await settingsBox.put('library_cleared_v2', true);
    }
    
    debugPrint('--- Hive Initialization Complete ---');
  } catch (e, stack) {
    debugPrint('CRITICAL ERROR during Hive initialization: $e');
    debugPrint(stack.toString());
    rethrow;
  }
});
