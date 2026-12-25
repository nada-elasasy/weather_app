import 'package:flutter/material.dart';
import 'package:weather_app/l10n/app_localizations.dart';
import 'package:weather_app/logic/daily_advice.dart';
import 'package:weather_app/models/weather_model.dart';

class AdviceCard extends StatelessWidget {
  const AdviceCard({Key? key, required this.day}) : super(key: key);
  final DayModel day;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final items = getAdvice(day);

    return Card(
      color: const Color(0xCCFFFFFF),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t.adviceTitle,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            if (items.isEmpty)
              Text(t.adviceNone)
            else
              for (final a in items)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(_icon(a), size: 22),
                      const SizedBox(width: 10),
                      Expanded(child: Text(_text(t, a))),
                    ],
                  ),
                ),
          ],
        ),
      ),
    );
  }

  IconData _icon(Advice a) {
    switch (a) {
      case Advice.umbrella:
        return Icons.umbrella;
      case Advice.sunscreen:
        return Icons.wb_sunny;
      case Advice.hot:
        return Icons.water_drop;
      case Advice.dust:
        return Icons.air;
      case Advice.jacket:
        return Icons.checkroom;
    }
  }

  String _text(AppLocalizations t, Advice a) {
    switch (a) {
      case Advice.umbrella:
        return t.adviceUmbrella;
      case Advice.sunscreen:
        return t.adviceSunscreen;
      case Advice.hot:
        return t.adviceHot;
      case Advice.dust:
        return t.adviceDust;
      case Advice.jacket:
        return t.adviceJacket;
    }
  }
}
