import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get appTitle;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a city'**
  String get searchHint;

  /// No description provided for @hourly.
  ///
  /// In en, this message translates to:
  /// **'Today by hour'**
  String get hourly;

  /// No description provided for @nextDays.
  ///
  /// In en, this message translates to:
  /// **'Next days'**
  String get nextDays;

  /// No description provided for @offlineNotice.
  ///
  /// In en, this message translates to:
  /// **'Offline. Last updated {time}'**
  String offlineNotice(String time);

  /// No description provided for @adviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s advice'**
  String get adviceTitle;

  /// No description provided for @adviceNone.
  ///
  /// In en, this message translates to:
  /// **'Nice weather today. Enjoy your day!'**
  String get adviceNone;

  /// No description provided for @adviceUmbrella.
  ///
  /// In en, this message translates to:
  /// **'Take an umbrella'**
  String get adviceUmbrella;

  /// No description provided for @adviceSunscreen.
  ///
  /// In en, this message translates to:
  /// **'Wear sunscreen and avoid the midday sun'**
  String get adviceSunscreen;

  /// No description provided for @adviceHot.
  ///
  /// In en, this message translates to:
  /// **'Drink water and go out in the evening'**
  String get adviceHot;

  /// No description provided for @adviceDust.
  ///
  /// In en, this message translates to:
  /// **'Keep windows closed and limit time outside'**
  String get adviceDust;

  /// No description provided for @adviceJacket.
  ///
  /// In en, this message translates to:
  /// **'Take a jacket'**
  String get adviceJacket;

  /// No description provided for @searchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search a city'**
  String get searchTitle;

  /// No description provided for @searchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchLabel;

  /// No description provided for @enterCity.
  ///
  /// In en, this message translates to:
  /// **'Enter a city name'**
  String get enterCity;

  /// No description provided for @maxTemp.
  ///
  /// In en, this message translates to:
  /// **'Max: {temp}°'**
  String maxTemp(String temp);

  /// No description provided for @minTemp.
  ///
  /// In en, this message translates to:
  /// **'Min: {temp}°'**
  String minTemp(String temp);

  /// No description provided for @updatedAt.
  ///
  /// In en, this message translates to:
  /// **'Updated at {time}'**
  String updatedAt(String time);

  /// No description provided for @noWeatherLine1.
  ///
  /// In en, this message translates to:
  /// **'Search for a city'**
  String get noWeatherLine1;

  /// No description provided for @noWeatherLine2.
  ///
  /// In en, this message translates to:
  /// **'to see its forecast'**
  String get noWeatherLine2;

  /// No description provided for @errorCityNotFound.
  ///
  /// In en, this message translates to:
  /// **'City not found'**
  String get errorCityNotFound;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again'**
  String get errorNetwork;

  /// No description provided for @errorUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again later'**
  String get errorUnknown;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
