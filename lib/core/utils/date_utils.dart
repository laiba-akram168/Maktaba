import 'package:intl/intl.dart';

class AppDateUtils {
  AppDateUtils._();

  static String formatShortDate(DateTime date) {
    return DateFormat.yMMMd().format(date);
  }

  static String formatFullDate(DateTime date) {
    return DateFormat.yMMMMEEEEd().format(date);
  }

  static String formatTime(DateTime date) {
    return DateFormat.jm().format(date);
  }

  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month && date.day == now.day;
  }
}
