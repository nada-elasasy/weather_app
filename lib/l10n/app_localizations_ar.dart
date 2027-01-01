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
  String get searchHint => 'البحث عن مدينة';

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
  String get adviceNone => 'الجو حلو النهارده. يوم سعيد!';

  @override
  String get adviceUmbrella => 'الشمسية مهمة النهارده';

  @override
  String get adviceSunscreen => 'مهم واقي الشمس وتجنب شمس الضهر';

  @override
  String get adviceHot => 'مهم شرب مية كتير والخروج بالليل';

  @override
  String get adviceDust => 'الأفضل قفل الشبابيك وتقليل الوقت بره';

  @override
  String get adviceJacket => 'الجاكت مهم النهارده';

  @override
  String get searchTitle => 'البحث عن مدينة';

  @override
  String get searchLabel => 'بحث';

  @override
  String get enterCity => 'اسم المدينة';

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
  String get noWeatherLine1 => 'البحث عن مدينة';

  @override
  String get noWeatherLine2 => 'لعرض توقعات الطقس';

  @override
  String get errorCityNotFound => 'المدينة غير موجودة';

  @override
  String get errorNetwork => 'لا يوجد اتصال بالإنترنت';

  @override
  String get errorUnknown => 'حدث خطأ غير متوقع';
}
