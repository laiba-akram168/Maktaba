import 'package:dio/dio.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../models/prayer_times_model.dart';

abstract class PrayerRemoteDataSource {
  Future<PrayerTimesModel> getPrayerTimesByCity(
    String city,
    String country,
    int method,
  );
}

class PrayerRemoteDataSourceImpl implements PrayerRemoteDataSource {
  final Dio dio;
  PrayerRemoteDataSourceImpl(this.dio);

  @override
  Future<PrayerTimesModel> getPrayerTimesByCity(
    String city,
    String country,
    int method,
  ) async {
    final response = await dio.get(
      ApiEndpoints.prayerByCity(city, country, method: method),
    );
    return PrayerTimesModel.fromJson(
      response.data['data']['timings'] as Map<String, dynamic>,
      response.data['data'] as Map<String, dynamic>,
      city,
    );
  }
}
