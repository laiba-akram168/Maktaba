import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String settingsBox = 'settings';
  static const String historyBox = 'history';
  static const String bookmarksBox = 'bookmarks';

  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(settingsBox);
    await Hive.openBox(historyBox);
    await Hive.openBox(bookmarksBox);
  }

  Box getBox(String boxName) => Hive.box(boxName);

  Future<void> clearAll() async {
    await Hive.box(settingsBox).clear();
    await Hive.box(historyBox).clear();
    await Hive.box(bookmarksBox).clear();
  }
}
