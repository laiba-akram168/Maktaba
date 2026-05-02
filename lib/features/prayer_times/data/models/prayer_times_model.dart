import 'package:flutter/material.dart';

class PrayerTimesModel {
  final String fajr;
  final String sunrise;
  final String dhuhr;
  final String asr;
  final String maghrib;
  final String isha;
  final String date;
  final String hijriDate;
  final String city;

  const PrayerTimesModel({
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
    required this.date,
    required this.hijriDate,
    required this.city,
  });

  factory PrayerTimesModel.fromJson(
      Map<String, dynamic> timings, Map<String, dynamic> date, String city) {
    final hijri = date['hijri'] as Map<String, dynamic>;
    return PrayerTimesModel(
      fajr: timings['Fajr'] ?? '--:--',
      sunrise: timings['Sunrise'] ?? '--:--',
      dhuhr: timings['Dhuhr'] ?? '--:--',
      asr: timings['Asr'] ?? '--:--',
      maghrib: timings['Maghrib'] ?? '--:--',
      isha: timings['Isha'] ?? '--:--',
      date: date['readable'] ?? '',
      hijriDate:
          '${hijri['day']} ${hijri['month']?['en'] ?? ''} ${hijri['year']}',
      city: city,
    );
  }

  String get nextPrayer {
    final now = TimeOfDay.now();
    for (final entry in allPrayers.entries) {
      if (_isAfterNow(entry.value, now)) return entry.key;
    }
    return 'Fajr'; // next day
  }

  Map<String, String> get allPrayers => {
        'Fajr': fajr,
        'Sunrise': sunrise,
        'Dhuhr': dhuhr,
        'Asr': asr,
        'Maghrib': maghrib,
        'Isha': isha,
      };

  bool _isAfterNow(String time, TimeOfDay now) {
    final parts = time.split(':');
    if (parts.length < 2) return false;
    final h = int.tryParse(parts[0]) ?? 0;
    final m = int.tryParse(parts[1].replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
    if (h > now.hour) return true;
    if (h == now.hour && m > now.minute) return true;
    return false;
  }
}
