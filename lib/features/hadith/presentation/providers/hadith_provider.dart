import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../../data/models/hadith_model.dart';
import '../../../../core/constants/api_endpoints.dart';

final randomHadithProvider = FutureProvider<HadithModel>((ref) async {
  return ref.watch(hadithProvider.future);
});

final hadithRefreshCountProvider = StateProvider<int>((ref) => 0);

final hadithProvider = FutureProvider<HadithModel>((ref) async {
  ref.watch(hadithRefreshCountProvider);
  try {
    // Sahih Muslim has ~7500 hadiths. We pick a random one between 1 and 7000.
    final index = math.Random().nextInt(7000) + 1;
    final engUrl = ApiEndpoints.randomHadith(index);
    final araUrl = ApiEndpoints.randomHadithAr(index);

    debugPrint('Fetching random hadith #$index from CDN...');
    
    // Fetch both English and Arabic versions in parallel
    final responses = await Future.wait([
      http.get(Uri.parse(engUrl)),
      http.get(Uri.parse(araUrl)),
    ]);

    if (responses[0].statusCode == 200 && responses[1].statusCode == 200) {
      final engBody = jsonDecode(responses[0].body);
      final araBody = jsonDecode(responses[1].body);
      
      return HadithModel(
        id: index.toString(),
        arabic: araBody['hadiths']?[0]?['text'] ?? araBody['text'] ?? '',
        english: engBody['hadiths']?[0]?['text'] ?? engBody['text'] ?? '',
        bookName: 'Sahih Muslim',
        grade: 'Sahih',
      );
    } else {
      throw Exception('Failed to fetch hadith from CDN');
    }
  } catch (e, stack) {
    debugPrint('Exception in hadithProvider: $e');
    debugPrint('Stack trace: $stack');
    rethrow;
  }
});
