import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {'Content-Type': 'application/json'},
  ));

  dio.interceptors.add(InterceptorsWrapper(
    onRequest: (options, handler) {
      // Add Sunnah.com key only on those requests
      if (options.baseUrl.contains('sunnah.com')) {
        options.headers['X-API-Key'] = dotenv.env['SUNNAH_API_KEY'] ?? '';
      }
      return handler.next(options);
    },
    onError: (DioException e, handler) {
      // Global error handling
      return handler.next(e);
    },
  ));

  return dio;
});
