import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:infinite_worlds_saga/core/models/game_config.dart';

class ConfigStorageService {
  static const _keyLastConfig = 'last_game_config';

  Future<void> save(GameConfig config) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = jsonEncode(config.toMap());
    await prefs.setString(_keyLastConfig, jsonStr);
  }

  Future<GameConfig?> load() async {
    final prefs = await SharedPreferences.getInstance();
    final str = prefs.getString(_keyLastConfig);
    if (str == null || str.isEmpty) return null;
    final map = jsonDecode(str) as Map<String, Object?>;
    return GameConfig.fromMap(map);
  }
}
