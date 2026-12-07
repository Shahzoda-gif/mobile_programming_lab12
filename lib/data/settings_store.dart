import 'package:shared_preferences/shared_preferences.dart';

class SettingsData {
  const SettingsData({
    this.seed = 'lab12',
    this.results = 20,
    this.nats = const [],
  });

  final String seed;
  final int results;
  final List<String> nats;

  SettingsData copyWith({
    String? seed,
    int? results,
    List<String>? nats,
  }) {
    return SettingsData(
      seed: seed ?? this.seed,
      results: results ?? this.results,
      nats: nats ?? this.nats,
    );
  }
}

class SettingsStore {
  static const _keySeed = 'settings_seed';
  static const _keyResults = 'settings_results';
  static const _keyNats = 'settings_nats';

  Future<SettingsData> load() async {
    final prefs = await SharedPreferences.getInstance();
    final seed = prefs.getString(_keySeed);
    final results = prefs.getInt(_keyResults);
    final nats = prefs.getStringList(_keyNats);

    return SettingsData(
      seed: (seed == null || seed.trim().isEmpty) ? 'lab12' : seed.trim(),
      results: (results == null || results <= 0) ? 20 : results,
      nats: nats ?? const [],
    );
  }

  Future<void> save(SettingsData data) async {
    final prefs = await SharedPreferences.getInstance();
    final normalizedSeed = data.seed.trim().isEmpty ? 'lab12' : data.seed.trim();
    await prefs.setString(_keySeed, normalizedSeed);
    await prefs.setInt(_keyResults, data.results);
    await prefs.setStringList(_keyNats, data.nats);
  }
}