import 'package:flutter/material.dart';
import '../../models/prayer_time.dart';
import 'prayer_card.dart';

class PrayerList extends StatelessWidget {
  final List<PrayerTime> times;
  const PrayerList({super.key, required this.times});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: times.map((t) => PrayerCard(prayer: t)).toList(),
    );
  }
}
