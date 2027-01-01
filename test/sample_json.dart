final Map<String, dynamic> sampleJson = {
  'location': {'name': 'Cairo'},
  'current': {
    'last_updated': '2026-12-24 09:05',
    'temp_c': 21.3,
    'condition': {'text': 'Sunny', 'icon': '//cdn.weatherapi.com/x.png'},
  },
  'forecast': {
    'forecastday': [
      {
        'date': '2026-12-24',
        'day': {
          'maxtemp_c': 25.0,
          'mintemp_c': 14.0,
          'condition': {'text': 'Sunny', 'icon': '//cdn.weatherapi.com/x.png'},
        },
        'hour': [
          {'time': '2026-12-24 00:00', 'temp_c': 15.0},
          {'time': '2026-12-24 01:00', 'temp_c': 14.5},
        ],
      }
    ]
  },
};
