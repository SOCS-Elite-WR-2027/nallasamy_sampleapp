import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/game_models.dart';

/// Local offline-first persistence backed by SharedPreferences.
class StorageService {
  static const String _profileKey = 'lg_student_profile';
  static const String _completionsKey = 'lg_completions';
  static const String _dailyActivityKey = 'lg_daily_activity';
  static const String _totalPointsKey = 'lg_total_points';

  final SharedPreferences _prefs;

  StorageService(this._prefs);

  static Future<StorageService> init() async {
    final prefs = await SharedPreferences.getInstance();
    return StorageService(prefs);
  }

  StudentProfile loadProfile() {
    final raw = _prefs.getString(_profileKey);
    if (raw == null || raw.isEmpty) {
      return StudentProfile.defaults();
    }
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return StudentProfile.fromJson(map);
    } catch (_) {
      return StudentProfile.defaults();
    }
  }

  Future<void> saveProfile(StudentProfile profile) async {
    await _prefs.setString(_profileKey, jsonEncode(profile.toJson()));
  }

  int loadTotalPoints() {
    return _prefs.getInt(_totalPointsKey) ?? 0;
  }

  Future<void> saveTotalPoints(int points) async {
    await _prefs.setInt(_totalPointsKey, points);
  }

  List<PuzzleCompletionRecord> loadCompletions() {
    final raw = _prefs.getString(_completionsKey);
    if (raw == null || raw.isEmpty) {
      return [];
    }
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => PuzzleCompletionRecord.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveCompletions(List<PuzzleCompletionRecord> records) async {
    final encoded = jsonEncode(records.map((e) => e.toJson()).toList());
    await _prefs.setString(_completionsKey, encoded);
  }

  Map<String, int> loadDailyActivity() {
    final raw = _prefs.getString(_dailyActivityKey);
    if (raw == null || raw.isEmpty) {
      return {};
    }
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return map.map((key, value) => MapEntry(key, (value as num).toInt()));
    } catch (_) {
      return {};
    }
  }

  Future<void> saveDailyActivity(Map<String, int> activity) async {
    await _prefs.setString(_dailyActivityKey, jsonEncode(activity));
  }

  Future<void> clearAllProgress() async {
    await _prefs.remove(_completionsKey);
    await _prefs.remove(_dailyActivityKey);
    await _prefs.remove(_totalPointsKey);
  }
}
