import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/data/weather_cache.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_services.dart';

class GetWeatherCubit extends Cubit<WeatherState> {
  GetWeatherCubit(this.cache, {WeatherServices? services})
      : _services = services ?? WeatherServices(Dio()),
        super(InitialState());

  final WeatherCache cache;
  final WeatherServices _services;

  WeatherModel? weatherModel;
  String? _lastCity;
  String _lastLang = 'en';

  Future<void> getWeather({
    required String cityName,
    String lang = 'en',
  }) async {
    _lastCity = cityName;
    _lastLang = lang;
    emit(WeatherLoadingState());

    try {
      final json = await _services.fetchForecast(cityName, lang: lang);
      final model = WeatherModel.fromJson(json);
      await cache.save(cityName, json);

      weatherModel = model;
      emit(WeatherSuccessState(model));
    } catch (e) {
      final cached = cache.load(cityName);
      if (cached != null) {
        final model = WeatherModel.fromJson(cached.data);
        weatherModel = model;
        emit(WeatherSuccessState(
          model,
          isOffline: true,
          savedAt: cached.savedAt,
        ));
      } else {
        emit(WeatherFailureState(
          e.toString().replaceFirst('Exception: ', ''),
        ));
      }
    }
  }

  void retry() {
    if (_lastCity != null) {
      getWeather(cityName: _lastCity!, lang: _lastLang);
    }
  }
}
