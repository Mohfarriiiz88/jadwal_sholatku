import 'package:flutter/material.dart';
import '../../models/prayer_time.dart';
import '../../utils/constants.dart';

class PrayerCard extends StatelessWidget {
  final PrayerTime prayer;
  const PrayerCard({super.key, required this.prayer});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: primaryColor.withOpacity(0.12),
            shape: BoxShape.circle,
          ),
          child: Center(child: Text(prayer.name[0], style: const TextStyle(fontWeight: FontWeight.bold))),
        ),
        title: Text(prayer.name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text("Waktu sholat"),
        trailing: Text(prayer.time, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
