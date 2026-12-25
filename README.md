<div align="center">

# Weather App

**A Flutter weather app that turns the forecast into advice you can act on.**
Hourly chart, 7-day outlook, offline mode, and English and Arabic with right-to-left layout.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![BLoC](https://img.shields.io/badge/BLoC-FF6A2A?style=for-the-badge&labelColor=111111)
![Hive](https://img.shields.io/badge/Hive-FFCA28?style=for-the-badge&logoColor=111111)
[![CI](https://github.com/nada-elasasy/weather_app/actions/workflows/ci.yml/badge.svg)](https://github.com/nada-elasasy/weather_app/actions/workflows/ci.yml)

<br />

<img src="screenshots/home.png" width="190" alt="Home" />
<img src="screenshots/forecast.png" width="190" alt="Forecast" />
<img src="screenshots/offline.png" width="190" alt="Offline mode" />
<img src="screenshots/arabic.png" width="190" alt="Arabic" />

</div>

## Table of contents

- [Features](#features)
- [Screenshots](#screenshots)
- [Smart daily advice](#smart-daily-advice)
- [How it works](#how-it-works)
- [Tech stack](#tech-stack)
- [Project structure](#project-structure)
- [Getting started](#getting-started)
- [Testing](#testing)
- [Design decisions](#design-decisions)
- [Roadmap](#roadmap)
- [Author](#author)

## Features

| | Feature | Details |
| --- | --- | --- |
| 🌡️ | **Current weather** | Live temperature, condition, today's high and low. |
| 📈 | **Hourly chart** | Today's temperature hour by hour, drawn with `fl_chart`. |
| 📅 | **Daily forecast** | Upcoming days with icons and highs and lows. The number of days depends on your WeatherAPI plan. |
| 💡 | **Smart daily advice** | Rules on the forecast produce advice like taking an umbrella or wearing sunscreen. |
| 📴 | **Offline mode** | The last result for each city is saved, and shown with its update time when there is no internet. |
| 🌍 | **Arabic and English** | Full translation, right-to-left layout, and weather descriptions in the