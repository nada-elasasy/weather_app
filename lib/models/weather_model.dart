class HourModel {
  final DateTime time;
  final double temp;

  HourModel({required this.time, required this.temp});

  factory HourModel.fromJson(Map<String, dynamic> json) {
    return HourModel(
      time: DateTime.parse(json['time']),
      temp: (json['temp_c'] as num).toDouble(),
    );
  }
}

class DayModel {
  final DateTime date;
  final double maxTemp;
  final double minTemp;
  final double chanceOfRain;
  final double uv;
  final String condition;
  final String icon;
  final List<HourModel> hours;

  DayModel({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.chanceOfRain,
    required this.uv,
    required this.condition,
    required this.icon,
    required this.hours,
  });

  factory DayModel.fromJson(Map<String, dynamic> json) {
    final day = json['day'];
    return DayModel(
      date: DateTime.parse(json['date']),
      maxTemp: (day['maxtemp_c'] as num).toDouble(),
      minTemp: (day['mintemp_c'] as num).toDouble(),
      chanceOfRain: (day['daily_chance_of_rain'] as num?)?.toDouble() ?? 0,
      uv: (day['uv'] as num?)?.toDouble() ?? 0,
      condition: day['condition']['text'],
      icon: 'https:${day['condition']['icon']}',
      hours: (json['hour'] as List).map((e) => HourModel.fromJson(e)).toList(),
    );
  }
}

class WeatherModel {
  final String cityName;
  final String? image;
  final DateTime date;
  final double temp;
  final double maxTemp;
  final double minTemp;
  final String weatherCondition;
  final int? conditionCode;
  final List<DayModel> days;

  WeatherModel({
    required this.cityName,
    this.image,
    required this.date,
    required this.temp,
    required this.maxTemp,
    required this.minTemp,
    required this.weatherCondition,
    this.conditionCode,
    required this.days,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final days = (json['forecast']['forecastday'] as List)
        .map((e) => DayModel.fromJson(e))
        .toList();

    return WeatherModel(
      cityName: json['location']['name'],
      image: json['forecast']['forecastday'][0]['day']['condition']['icon'],
      date: DateTime.parse(json['current']['last_updated']),
      temp: (json['current']['temp_c'] as num).toDouble(), // الحرارة الحالية
      maxTemp: days.first.maxTemp,
      minTemp: days.first.minTemp,
      weatherCondition: json['current']['condition']['text'],
      conditionCode: json['current']['condition']['code'] as int?,
      days: days,
    );
  }

  String? get imageUrl => image == null ? null : 'https:$image';
}
