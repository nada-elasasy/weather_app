import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/l10n/app_localizations.dart';
import 'package:weather_app/main.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/widgets/daily_list.dart';
import 'package:weather_app/widgets/hourly_chart.dart';

class WeatherInfoBody extends StatelessWidget {
  const WeatherInfoBody({
    Key? key,
    required this.weather,
    this.isOffline = false,
    this.savedAt,
  }) : super(key: key);

  final WeatherModel weather;
  final bool isOffline;
  final DateTime? savedAt;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final color = getthemeColor(weather.weatherCondition);
    const cardColor = Color(0xCCFFFFFF);

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color[700]!, color[50]!],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              if (isOffline && savedAt != null)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    t.offlineNotice(
                        DateFormat('d MMM, HH:mm').format(savedAt!)),
                    textAlign: TextAlign.center,
                  ),
                ),
              Text(
                weather.cityName,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
              ),
              Text(
                'updated at ${DateFormat('HH:mm').format(weather.date)}',
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (weather.imageUrl != null)
                    Image.network(weather.imageUrl!, width: 64),
                  Text(
                    '${weather.temp.round()}°',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 48),
                  ),
                  Column(
                    children: [
                      Text('Maxtemp: ${weather.maxTemp.round()}',
                          style: const TextStyle(fontSize: 16)),
                      Text('Mintemp: ${weather.minTemp.round()}',
                          style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                weather.weatherCondition,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
              ),
              const SizedBox(height: 24),
              Card(
                color: cardColor,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t.hourly,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 12),
                      HourlyChart(hours: weather.days.first.hours),
                    ],
                  ),
                ),
              ),
              Card(
                color: cardColor,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                        child: Text(t.nextDays,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                      ),
                      DailyList(days: weather.days),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
