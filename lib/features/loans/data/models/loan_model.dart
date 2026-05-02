import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'loan_model.g.dart';

@HiveType(typeId: 1)
class LoanModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String bookTitle;
  @HiveField(2)
  final String lentTo;
  @HiveField(3)
  final DateTime lentDate;
  @HiveField(4)
  bool isReturned;
  @HiveField(5)
  DateTime? returnedDate;
  @HiveField(6)
  String? phoneNumber;

  LoanModel({
    required this.id,
    required this.bookTitle,
    required this.lentTo,
    required this.lentDate,
    this.isReturned = false,
    this.returnedDate,
    this.phoneNumber,
  });

  int get daysSinceLent => DateTime.now().difference(lentDate).inDays;

  double get guiltLevel => (daysSinceLent / 90).clamp(0.0, 1.0);

  String get guiltLabel {
    final g = guiltLevel;
    if (g < 0.15) return 'Fresh';
    if (g < 0.40) return 'Mild';
    if (g < 0.65) return 'Moderate';
    if (g < 0.85) return 'Overdue';
    return 'Very overdue';
  }

  Color get guiltColor {
    final g = guiltLevel;
    if (g < 0.15) return const Color(0xFF639922);
    if (g < 0.40) return const Color(0xFF4A8BAA);
    if (g < 0.65) return const Color(0xFFEF9F27);
    if (g < 0.85) return const Color(0xFFD85A30);
    return const Color(0xFFE24B4A);
  }
}
