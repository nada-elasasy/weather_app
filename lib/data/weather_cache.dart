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

  Future<void> save(String query, Map<String, dynamic> json) {
    return box.put(
      query.toLowerCase().trim(),
      jsonEncode({
        'savedAt': DateTime.now().toIso8601String(),
        'data': json,
      }),
    );
  }

  CachedWeather? load(String query) {
    final raw = box.get(query.toLowerCase().trim());
    if (raw == null) return null;

    final decoded = jsonDecode(raw as String);
    return CachedWeather(
      Map<String, dynamic>.from(decoded['data']),
      DateTime.parse(decoded['savedAt']),
    );
  }
}
