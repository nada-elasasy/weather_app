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
  await Hive.openBox('favorites');

  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(
        WeatherCache(Hive.box('weather_cache')),
      ),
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
                      ?.weatherCondition,
                ),
                appBarTheme: AppBarTheme(
                  backgroundColor: getthemeColor(
                    BlocProvider.of<GetWeatherCubit>(context)
                        .weatherModel
                        ?.weatherCondition,
                  ),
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

MaterialColor getthemeColor(String? condition) {
  final c = condition?.toLowerCase();
  if (c == null) {
    return Colors.blue;
  }
  if (c == 'sunny' || c == 'clear') {
    return Colors.orange;
  } else if (c == 'partly cloudy') {
    return Colors.lightBlue;
  } else if (c == 'cloudy' || c == 'overcast') {
    return Colors.grey;
  } else if (c.contains('thunder')) {
    return Colors.deepPurple;
  } else if (c.contains('freezing')) {
    return Colors.indigo;
  } else if (c.contains('sleet')) {
    return Colors.teal;
  } else if (c.contains('snow') ||
      c.contains('blizzard') ||
      c.contains('ice pellets')) {
    return Colors.cyan;
  } else if (c.contains('rain') || c.contains('drizzle')) {
    return Colors.blue;
  } else if (c.contains('sandstorm') || c.contains('dust storm')) {
    return Colors.deepOrange;
  } else if (c.contains('dust') || c.contains('haze')) {
    return Colors.amber;
  } else if (c.contains('smoke') || c.contains('smog')) {
    return Colors.brown;
  } else if (c.contains('fog') || c.contains('mist')) {
    return Colors.blueGrey;
  } else {
    return Colors.blue; // Default color for unrecognized conditions
  }
}
