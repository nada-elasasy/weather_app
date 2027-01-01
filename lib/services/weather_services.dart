import 'package:dio/dio.dart';
import 'package:weather_app/models/weather_model.dart';

enum WeatherError { cityNotFound, network, unknown }

class WeatherException implements Exception {
  WeatherException(this.error);
  final WeatherError error;
}

class WeatherServices {
  final Dio dio;
  final String baseUrl = 'https://api.weatherapi.com/v1';
  final String apiKey = const String.fromEnvironment('WEATHER_API_KEY');
  WeatherServices(this.dio);

  Future<Map<String, dynamic>> fetchForecast(
    String query, {
    String lang = 'en',
  }) async {
    try {
      final response = await dio.get(
        '$baseUrl/forecast.json',
        queryParameters: {'key': apiKey, 'q': query, 'days': 7, 'lang': lang},
      );
      return Map<String, dynamic>.from(response.data);
    } on DioException catch (e) {
      throw WeatherException(_readError(e));
    } catch (e) {
      throw WeatherException(WeatherError.unknown);
    }
  }

  Future<WeatherModel> getCurrentWeather({required String cityName}) async {
    final json = await fetchForecast(cityName);
    return WeatherModel.fromJson(json);
  }

  Future<List<String>> searchCities(String query) async {
    if (query.trim().length < 2) return [];
    final response = await dio.get(
      '$baseUrl/search.json',
      queryParameters: {'key': apiKey, 'q': query},
    );
    return (response.data as List)
        .map((e) => '${e['name']}, ${e['country']}')
        .toList();
  }

  WeatherError _readError(DioException e) {
    if (e.response == null) return WeatherError.network;
    final data = e.response?.data;
    // WeatherAPI code 1006: no matching location.
    if (data is Map && data['error'] is Map && data['error']['code'] == 1006) {
      return WeatherError.cityNotFound;
    }
    return WeatherError.unknown;
  }
}
