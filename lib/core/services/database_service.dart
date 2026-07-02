import 'package:hive_flutter/hive_flutter.dart';
import 'package:local_convert/models/history_item.dart';

class DatabaseService {
  static const String  _historyBoxName = "history_box";
  static const String _settingsBoxName = "settings_box";
  static const String  _themeModeKey = "theme_mode";

  static Box<HistoryItem>? _historyBox;
  static Box? _settingsBox;

static Future<void> init()async{
  await Hive.initFlutter();
  Hive.registerAdapter(HistoryItemAdapter());
  _historyBox = await Hive.openBox<HistoryItem>(_historyBoxName);
  _settingsBox = await Hive.openBox(_settingsBoxName);
}


// History Operations
static List<HistoryItem> getHistory(){
  if (_historyBox == null) return [];
  return _historyBox!.values.toList()..sort((a, b) => b.timestamp.compareTo(a.timestamp));
}

static Future<void> addToHistory(HistoryItem item)async{
  if (_historyBox == null) return;
  await _historyBox!.add(item);
}

static Future<void> deleteHistoryItem(String id)async{
  if (_historyBox == null) return;
  await _historyBox!.delete(id);
}

static Future<void> clearHistory()async{
  if (_historyBox == null) return;
  await _historyBox!.clear();
}

// Theme Settings
static bool isDarkMode(){
  if(_settingsBox == null) return false;
  return _settingsBox!.get(_themeModeKey, defaultValue: false) as bool;
}
static Future<void> setDarkMode(bool isDark)async{
  if(_settingsBox == null) return;
  await _settingsBox!.put(_themeModeKey, isDark);
}
  
}