// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'الطقس';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get searchHint => 'ابحث عن مدينة';

  @override
  String get hourly => 'اليوم بالساعة';

  @override
  String get nextDays => 'الأيام القادمة';

  @override
  String offlineNotice(String time) {
    return 'بدون إنترنت. آخر تحديث $time';
  }

  @override
  String get adviceTitle => 'نصيحة اليوم';

  @override
  String get adviceNone => 'الجو حلو النهارده. استمتعي بيومك!';

  @override
  String get adviceUmbrella => 'خدي شمسية';

  @override
  String get adviceSunscreen => 'حطي واقي شمس وتجنبي الشمس وقت الضهر';

  @override
  String get adviceHot => 'اشربي مية كتير واخرجي بالليل';

  @override
  String get adviceDust => 'اقفلي الشبابيك وقللي الوقت بره';

  @override
  String get adviceJacket => 'خدي جاكت';

  @override
  String get searchTitle => 'ابحث عن مدينة';

  @override
  String get searchLabel => 'بحث';

  @override
  String get enterCity => 'اكتب اسم المدينة';

  @override
  String maxTemp(String temp) {
    return 'الكبرى: $temp°';
  }

  @override
  String minTemp(String temp) {
    return 'الصغرى: $temp°';
  }

  @override
  String updatedAt(String time) {
    return 'آخر تحديث $time';
  }

  @override
  String get noWeatherLine1 => 'مفيش طقس لسه 😔 ابدأ';

  @override
  String get noWeatherLine2 => 'بالبحث دلوقتي 🔍';
}
