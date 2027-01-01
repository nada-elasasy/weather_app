import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/data/weather_cache.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_services.dart';

class GetWeatherCubit extends Cubit<WeatherState> {
  GetWeatherCubit(this.cache, {WeatherServices? services, this.onCityLoaded})
    : _services = services ?? WeatherServices(Dio()),
      super(InitialState());

  final WeatherCache cache;
  final WeatherServices _services;

  /// Called only after a city was loaded successfully (online or from cache).
  final void Function(String city)? onCityLoaded;

  WeatherModel? weatherModel;
  String? _lastCity;
  String _lastLang = 'en';

  Future<void> getWeather({
    required String cityName,
    String lang = 'en',
    bool showLoading = true,
  }) async {
    _lastCity = cityName;
    _lastLang = lang;
    if (showLoading) emit(WeatherLoadingState());

    try {
      final json = await _services.fetchForecast(cityName, lang: lang);
      final model = WeatherModel.fromJson(json);
      await cache.save(cityName, json, lang: lang);

      weatherModel = model;
      emit(WeatherSuccessState(model));
      onCityLoaded?.call(cityName);
    } catch (e) {
      final cached = cache.load(cityName, lang: lang);
      if (cached != null) {
        final model = WeatherModel.fromJson(cached.data);
        weatherModel = model;
        emit(
          WeatherSuccessState(model, isOffline: true, savedAt: cached.savedAt),
        );
        onCityLoaded?.call(cityName);
      } else {
        emit(
          WeatherFailureState(
            e is WeatherException ? e.error : WeatherError.unknown,
          ),
        );
      }
    }
  }

  Future<void> retry() async {
    if (_lastCity != null) {
      await getWeather(
        cityName: _lastCity!,
        lang: _lastLang,
        // Keep the current forecast on screen while refreshing.
        showLoading: state is! WeatherSuccessState,
      );
    }
  }
}
