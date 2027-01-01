import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/logic/daily_advice.dart';
import 'package:weather_app/models/weather_model.dart';

DayModel day({
  double max = 25,
  double min = 18,
  double rain = 0,
  double uv = 3,
  String condition = 'Sunny',
}) => DayModel(
  date: DateTime(2027),
  maxTemp: max,
  minTemp: min,
  chanceOfRain: rain,
  uv: uv,
  condition: condition,
  icon: '',
  hours: [],
);

void main() {
  test('no advice on a mild day', () {
    expect(getAdvice(day()), isEmpty);
  });

  test('advice starts at the thresholds', () {
    expect(getAdvice(day(rain: 50)), [Advice.umbrella]);
    expect(getAdvice(day(uv: 6)), [Advice.sunscreen]);
    expect(getAdvice(day(max: 35)), [Advice.hot]);
    expect(getAdvice(day(min: 11)), [Advice.jacket]);
  });

  test('detects dust in English and Arabic', () {
    expect(getAdvice(day(condition: 'Blowing dust')), [Advice.dust]);
    expect(getAdvice(day(condition: 'عاصفة رملية')), [Advice.dust]);
  });
}
