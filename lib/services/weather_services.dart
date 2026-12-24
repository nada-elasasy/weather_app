import 'package:dio/dio.dart';
import 'package:weather_app/models/weather_model.dart';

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
        queryParameters: {
          'key': apiKey,
          'q': query,
          'days': 7,
          'lang': lang,
        },
      );
      return Map<String, dynamic>.from(response.data);
    } on DioException catch (e) {
      final String errorMessage = e.response?.data?['error']?['message'] ??
          'Check your internet connection and try again';
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception('An unexpected error occurred');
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
    return (response.data as List).map((e) => e['name'] as String).toList();
  }
}
