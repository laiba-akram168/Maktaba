import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../../data/models/prayer_times_model.dart';
import '../../../../core/constants/api_endpoints.dart';

import '../../../../core/services/location_service.dart';
import 'package:geolocator/geolocator.dart';

final prayerCityProvider = StateProvider<String>((ref) => 'Lahore');
final prayerCountryProvider = StateProvider<String>((ref) => 'PK');

final userLocationProvider = FutureProvider<Position?>((ref) async {
  return await LocationService.getCurrentPosition();
});

final prayerTimesProvider = FutureProvider<PrayerTimesModel>((ref) async {
  final posAsync = ref.watch(userLocationProvider);
  final city = ref.watch(prayerCityProvider);
  final country = ref.watch(prayerCountryProvider);

  String url;
  String displayName = city;

  // Use location if available
  if (posAsync.value != null) {
    final pos = posAsync.value!;
    url = ApiEndpoints.prayerByCoords(pos.latitude, pos.longitude);
    displayName = 'Current Location';
    debugPrint(
        'Fetching prayer times by coordinates: ${pos.latitude}, ${pos.longitude}');
  } else {
    url = ApiEndpoints.prayerByCity(city, country);
    debugPrint('Fetching prayer times by city: $city, $country');
  }

  try {
    final res = await http.get(Uri.parse(url));
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body)['data'];
      return PrayerTimesModel.fromJson(
        data['timings'] as Map<String, dynamic>,
        data['date'] as Map<String, dynamic>,
        displayName,
      );
    }
    throw Exception('Failed to fetch prayer times: ${res.statusCode}');
  } catch (e) {
    debugPrint('Exception in prayerTimesProvider: $e');
    rethrow;
  }
});
