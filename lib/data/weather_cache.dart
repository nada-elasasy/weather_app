import 'dart:convert';
import 'package:hive/hive.dart';

class CachedWeather {
  final Map<String, dynamic> data;
  final DateTime savedAt;

  CachedWeather(this.data, this.savedAt);
}

class WeatherCache {
  final Box box;
  WeatherCache(this.box);

  String _key(String query, String lang) => '$lang:${query.toLowerCase().trim()}';

  Future<void> save(
    String query,
    Map<String, dynamic> json, {
    String lang = 'en',
  }) {
    return box.put(
      _key(query, lang),
      jsonEncode({
        'savedAt': DateTime.now().toIso8601String(),
        'data': json,
      }),
    );
  }

  CachedWeather? load(String query, {String lang = 'en'}) {
    // Prefer the current language, then the other one, then old-style keys.
    final raw = box.get(_key(query, lang)) ??
        box.get(_key(query, lang == 'ar' ? 'en' : 'ar')) ??
        box.get(query.toLowerCase().trim());
    if (raw == null) return null;

    final decoded = jsonDecode(raw as String);
    return CachedWeather(
      Map<String, dynamic>.from(decoded['data']),
      DateTime.parse(decoded['savedAt']),
    );
  }
}
