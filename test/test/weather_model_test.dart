import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather_model.dart';
import 'sample_json.dart';

void main() {
  test('WeatherModel parses current temp, forecast and hours', () {
    final m = WeatherModel.fromJson(sampleJson);

    expect(m.cityName, 'Cairo');
    expect(m.temp, 21.3);
    expect(m.maxTemp, 25.0);
    expect(m.minTemp, 14.0);
    expect(m.weatherCondition, 'Sunny');
    expect(m.days.length, 1);
    expect(m.days.first.hours.length, 2);
    expect(m.imageUrl, startsWith('https:'));
  });
}
