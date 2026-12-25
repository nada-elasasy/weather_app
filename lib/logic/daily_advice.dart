import 'package:weather_app/models/weather_model.dart';

enum Advice { umbrella, sunscreen, hot, dust, jacket }

List<Advice> getAdvice(DayModel day) {
  final advice = <Advice>[];

  if (day.chanceOfRain >= 50) advice.add(Advice.umbrella);
  if (day.uv >= 6) advice.add(Advice.sunscreen);
  if (day.maxTemp >= 35) advice.add(Advice.hot);
  if (_isDusty(day.condition)) advice.add(Advice.dust);
  if (day.minTemp < 12) advice.add(Advice.jacket);

  return advice;
}

bool _isDusty(String condition) {
  final c = condition.toLowerCase();
  return c.contains('dust') ||
      c.contains('sand') ||
      c.contains('غبار') ||
      c.contains('رمل') ||
      c.contains('أتربة');
}
