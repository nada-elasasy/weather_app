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
}
