// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Weather';

  @override
  String get retry => 'Retry';

  @override
  String get searchHint => 'Search for a city';

  @override
  String get hourly => 'Today by hour';

  @override
  String get nextDays => 'Next days';

  @override
  String offlineNotice(String time) {
    return 'Offline. Last updated $time';
  }

  @override
  String get adviceTitle => 'Today\'s advice';

  @override
  String get adviceNone => 'Nice weather today. Enjoy your day!';

  @override
  String get adviceUmbrella => 'Take an umbrella';

  @override
  String get adviceSunscreen => 'Wear sunscreen and avoid the midday sun';

  @override
  String get adviceHot => 'Drink water and go out in the evening';

  @override
  String get adviceDust => 'Keep windows closed and limit time outside';

  @override
  String get adviceJacket => 'Take a jacket';

  @override
  String get searchTitle => 'Search a city';

  @override
  String get searchLabel => 'Search';

  @override
  String get enterCity => 'Enter a city name';

  @override
  String maxTemp(String temp) {
    return 'Max: $temp°';
  }

  @override
  String minTemp(String temp) {
    return 'Min: $temp°';
  }

  @override
  String updatedAt(String time) {
    return 'Updated at $time';
  }

  @override
  String get noWeatherLine1 => 'Search for a city';

  @override
  String get noWeatherLine2 => 'to see its forecast';

  @override
  String get errorCityNotFound => 'City not found';

  @override
  String get errorNetwork => 'Check your internet connection and try again';

  @override
  String get errorUnknown => 'Something went wrong. Try again later';
}
