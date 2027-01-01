import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_services.dart';

class WeatherState {}

class InitialState extends WeatherState {}

class WeatherLoadingState extends WeatherState {}

class WeatherSuccessState extends WeatherState {
  final WeatherModel weatherModel;
  final bool isOffline;
  final DateTime? savedAt;

  WeatherSuccessState(
    this.weatherModel, {
    this.isOffline = false,
    this.savedAt,
  });
}

class WeatherFailureState extends WeatherState {
  final WeatherError error;
  WeatherFailureState(this.error);
}
