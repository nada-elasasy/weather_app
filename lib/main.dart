import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/views/home_view.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:weather_app/l10n/app_localizations.dart';
import 'package:weather_app/data/weather_cache.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('weather_cache');
  await Hive.openBox('settings');

  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = GetWeatherCubit(
          WeatherCache(Hive.box('weather_cache')),
          onCityLoaded: (city) => Hive.box('settings').put('lastCity', city),
        );
        // Open on the last city the user picked.
        final city = Hive.box('settings').get('lastCity') as String?;
        if (city != null) {
          final code =
              WidgetsBinding.instance.platformDispatcher.locale.languageCode;
          cubit.getWeather(cityName: city, lang: code == 'ar' ? 'ar' : 'en');
        }
        return cubit;
      },
      // Create the cubit right away, not on first read.
      lazy: false,
      child: Builder(
        builder: (context) => BlocBuilder<GetWeatherCubit, WeatherState>(
          builder: (context, state) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              theme: ThemeData(
                primarySwatch: getthemeColor(
                  BlocProvider.of<GetWeatherCubit>(context)
                      .weatherModel
                      ?.conditionCode,
                ),
                appBarTheme: AppBarTheme(
                  backgroundColor: getthemeColor(
                    BlocProvider.of<GetWeatherCubit>(context)
                        .weatherModel
                        ?.conditionCode,
                  ),
                  foregroundColor: ThemeData.estimateBrightnessForColor(
                            getthemeColor(
                              BlocProvider.of<GetWeatherCubit>(context)
                                  .weatherModel
                                  ?.conditionCode,
                            ),
                          ) ==
                          Brightness.dark
                      ? Colors.white
                      : Colors.black,
                  elevation: 4,
                  shadowColor: Colors.black,
                ),
              ),
              home: const HomeView(),
            );
          },
        ),
      ),
    );
  }
}

// WeatherAPI condition codes are the same in every language.
MaterialColor getthemeColor(int? code) {
  return switch (code ?? 0) {
    1000 => Colors.orange,
    1003 => Colors.lightBlue,
    1006 || 1009 => Colors.grey,
    1030 || 1135 => Colors.blueGrey,
    1087 || 1273 || 1276 || 1279 || 1282 => Colors.deepPurple,
    1072 || 1147 || 1168 || 1171 || 1198 || 1201 => Colors.indigo,
    1069 || 1204 || 1207 || 1249 || 1252 => Colors.teal,
    1066 || 1114 || 1117 || 1237 || 1261 || 1264 => Colors.cyan,
    >= 1210 && <= 1225 => Colors.cyan,
    >= 1255 && <= 1258 => Colors.cyan,
    1012 || 1015 || 1018 || 1045 || 1048 => Colors.amber,
    1021 || 1024 || 1027 => Colors.deepOrange,
    1033 || 1036 || 1039 || 1042 => Colors.brown,
    _ => Colors.blue,
  };
}
