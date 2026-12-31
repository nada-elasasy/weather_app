<div align="center">

# Weather App

**A Flutter weather app that turns the forecast into advice you can act on.**
Hourly chart, daily forecast, offline mode, and English and Arabic with right-to-left layout.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![BLoC](https://img.shields.io/badge/BLoC-FF6A2A?style=for-the-badge&labelColor=111111)
![Hive](https://img.shields.io/badge/Hive-FFCA28?style=for-the-badge&logoColor=111111)

[![CI](https://github.com/nada-elasasy/weather_app/actions/workflows/ci.yml/badge.svg)](https://github.com/nada-elasasy/weather_app/actions/workflows/ci.yml)
[![Release APK](https://github.com/nada-elasasy/weather_app/actions/workflows/release.yml/badge.svg)](https://github.com/nada-elasasy/weather_app/actions/workflows/release.yml)


<a href="https://github.com/nada-elasasy/weather_app/releases/latest">
  <img src="https://img.shields.io/badge/Download-Latest_Release-2EA44F?style=for-the-badge&logo=android&logoColor=white" alt="Download the latest release" />
</a>


<br />

<img src="screenshots/home.png" width="190" alt="Home" />
<img src="screenshots/search.png" width="190" alt="City search" />
<img src="screenshots/forecast.png" width="190" alt="Forecast" />
<img src="screenshots/offline.png" width="190" alt="Offline mode" />
<img src="screenshots/arabic.png" width="190" alt="Arabic" />


</div>

## Table of contents

- [Features](#features)
- [Smart daily advice](#smart-daily-advice)
- [How it works](#how-it-works)
- [Tech stack](#tech-stack)
- [Project structure](#project-structure)
- [Getting started](#getting-started)
- [Testing](#testing)
- [Author](#author)

## Features
| | Feature | Details |
| --- | --- | --- |
| 🔍 | **City search** | Suggestions with country names as you type. |
| 🕘 | **Last city** | Opens on the city you searched last. |
| 🔄 | **Pull to refresh** | Swipe down to update the forecast. |
| 🌡️ | **Current weather** | Live temperature, condition, today's high and low. |
| 📈 | **Hourly chart** | Today's temperature hour by hour, drawn with `fl_chart`. |
| 📅 | **Daily forecast** | Upcoming days with icons, highs and lows. The number of days depends on your WeatherAPI plan. |
| 💡 | **Smart daily advice** | Rules applied to the forecast produce practical tips. |
| 📴 | **Offline mode** | The last result for each city is saved and shown with its update time. |
| 🌍 | **Arabic and English** | Full translation with right-to-left layout. |

## Smart daily advice

The app reads the forecast and suggests what to do, such as taking an umbrella or wearing sunscreen.

## How it works

1. The app requests the forecast for a city from WeatherAPI.
2. A successful result is saved locally with Hive.
3. Without internet, the last saved result is shown with its update time.

## Tech stack

| Purpose | Tool |
| --- | --- |
| Framework | Flutter and Dart |
| State management | flutter_bloc (Cubit) |
| Networking | Dio |
| Local storage | Hive |
| Charts | fl_chart |
| Localization | flutter_localizations, intl |
| Testing | flutter_test, bloc_test, mocktail |
| CI/CD | GitHub Actions |

## Project structure

```
lib/
├── cubits/     # State management
├── data/       # Data layer
├── l10n/       # Translations
├── logic/      # App logic
├── models/     # Data models
├── services/   # API services
├── views/      # Screens
├── widgets/    # Reusable widgets
└── main.dart
```

## Getting started

1. Get a free API key from [weatherapi.com](https://www.weatherapi.com).
2. Create a file named `env.json` in the project root:

```json
{ "WEATHER_API_KEY": "your_key_here" }
```

3. Install and run with Flutter 3.47.9:

```bash
git clone https://github.com/nada-elasasy/weather_app
cd weather_app
flutter pub get
flutter gen-l10n
flutter run --dart-define-from-file=env.json
```

## Testing

```bash
flutter test
```

## Author

**Nada Mohamed El-Asasy**

- GitHub: [nada-elasasy](https://github.com/nada-elasasy)
- LinkedIn: [Nada Mohamed](https://www.linkedin.com/in/nada-mohammed-174917388)