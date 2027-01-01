import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/data/weather_cache.dart';
import 'package:weather_app/services/weather_services.dart';

import 'sample_json.dart';

class MockServices extends Mock implements WeatherServices {}

class MockCache extends Mock implements WeatherCache {}

void main() {
  late MockServices services;
  late MockCache cache;

  setUp(() {
    services = MockServices();
    cache = MockCache();
  });

  blocTest<GetWeatherCubit, WeatherState>(
    'emits Loading then Success when the API works',
    build: () {
      when(() => services.fetchForecast(any(), lang: any(named: 'lang')))
          .thenAnswer((_) async => sampleJson);
      when(() => cache.save(any(), any(), lang: any(named: 'lang'))).thenAnswer((_) async {});
      return GetWeatherCubit(cache, services: services);
    },
    act: (cubit) => cubit.getWeather(cityName: 'Cairo'),
    expect: () => [isA<WeatherLoadingState>(), isA<WeatherSuccessState>()],
  );

  blocTest<GetWeatherCubit, WeatherState>(
    'emits Failure when the API fails and there is no cache',
    build: () {
      when(() => services.fetchForecast(any(), lang: any(named: 'lang')))
          .thenThrow(Exception('No internet'));
      when(() => cache.load(any(), lang: any(named: 'lang'))).thenReturn(null);
      return GetWeatherCubit(cache, services: services);
    },
    act: (cubit) => cubit.getWeather(cityName: 'Cairo'),
    expect: () => [isA<WeatherLoadingState>(), isA<WeatherFailureState>()],
  );

  blocTest<GetWeatherCubit, WeatherState>(
    'shows cached data as offline when the API fails',
    build: () {
      when(() => services.fetchForecast(any(), lang: any(named: 'lang')))
          .thenThrow(Exception('No internet'));
      when(() => cache.load(any(), lang: any(named: 'lang')))
          .thenReturn(CachedWeather(sampleJson, DateTime(2026, 12, 24)));
      return GetWeatherCubit(cache, services: services);
    },
    act: (cubit) => cubit.getWeather(cityName: 'Cairo'),
    expect: () => [isA<WeatherLoadingState>(), isA<WeatherSuccessState>()],
    verify: (cubit) {
      final state = cubit.state as WeatherSuccessState;
      expect(state.isOffline, true);
    },
  );
}
