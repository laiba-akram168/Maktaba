import 'package:hive/hive.dart';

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

  LoanModel({
    required this.id,
    required this.bookTitle,
    required this.lentTo,
    required this.lentDate,
    this.isReturned = false,
  });

  // Guilt level: 0.0 (fresh) → 1.0 (very overdue)
  double get guiltLevel {
    final days = DateTime.now().difference(lentDate).inDays;
    return (days / 90).clamp(0.0, 1.0);
  }

  String get guiltLabel {
    final g = guiltLevel;
    if (g < 0.2) return 'Fresh';
    if (g < 0.5) return 'Moderate';
    if (g < 0.8) return 'Overdue';
    return 'Very overdue';
  }
}
