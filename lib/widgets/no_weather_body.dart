import 'package:flutter/material.dart';
import 'package:weather_app/l10n/app_localizations.dart';
import 'package:weather_app/views/search_view.dart';

class NoWeatherBody extends StatelessWidget {
  const NoWeatherBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.wb_sunny_rounded,
              size: 96,
              color: Colors.orange.shade400,
            ),
            const SizedBox(height: 24),
            Text(
              t.noWeatherLine1,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22),
            ),
            Text(
              t.noWeatherLine2,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: Colors.blue),
              onPressed: () => Navigator.of(context)
                  .push(MaterialPageRoute(builder: (_) => const SearchView())),
              icon: const Icon(Icons.search),
              label: Text(t.searchTitle),
            ),
          ],
        ),
      ),
    );
  }
}
