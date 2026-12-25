import 'package:flutter/material.dart';
import 'package:weather_app/l10n/app_localizations.dart';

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
            Text(t.noWeatherLine1, style: const TextStyle(fontSize: 30)),
            Text(t.noWeatherLine2, style: const TextStyle(fontSize: 30)),
          ],
        ),
      ),
    );
  }
}
