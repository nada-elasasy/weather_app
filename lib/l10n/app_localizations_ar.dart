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
}
