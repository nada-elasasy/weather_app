import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/l10n/app_localizations.dart';
import 'package:weather_app/services/weather_services.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final _services = WeatherServices(Dio());
  Timer? _debounce;
  String _query = '';
  List<String> _cities = [];

  void _onChanged(String value) {
    _query = value.trim();
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _suggest);
  }

  Future<void> _suggest() async {
    final query = _query;
    var cities = <String>[];
    try {
      cities = await _services.searchCities(query);
    } catch (_) {
      // Suggestions are optional: the user can still submit the text.
    }
    // Ignore answers that arrive after the text has changed.
    if (mounted && query == _query) setState(() => _cities = cities);
  }

  void _select(String value) {
    final city = value.trim();
    if (city.isEmpty) return;
    Hive.box('settings').put('lastCity', city);
    context.read<GetWeatherCubit>().getWeather(
      cityName: city,
      lang: Localizations.localeOf(context).languageCode,
    );
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(t.searchTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              autofocus: true,
              textInputAction: TextInputAction.search,
              onChanged: _onChanged,
              onSubmitted: _select,
              decoration: InputDecoration(
                hintText: t.enterCity,
                prefixIcon: const Icon(Icons.search),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: _cities.length,
                itemBuilder: (context, index) => ListTile(
                  leading: const Icon(Icons.location_on_outlined),
                  title: Text(_cities[index]),
                  onTap: () => _select(_cities[index]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
