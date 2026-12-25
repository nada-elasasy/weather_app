import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/models/weather_model.dart';

class DailyList extends StatelessWidget {
  const DailyList({Key? key, required this.days}) : super(key: key);
  final List<DayModel> days;

  @override
  Widget build(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: days.length,
      itemBuilder: (context, i) {
        final d = days[i];
        return ListTile(
          leading: Image.network(
            d.icon,
            width: 40,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.cloud, size: 32),
          ),
          title: Text(DateFormat('EEEE', lang).format(d.date)),
          subtitle: Text(d.condition),
          trailing: Text('${d.maxTemp.round()}° / ${d.minTemp.round()}°'),
        );
      },
    );
  }
}
