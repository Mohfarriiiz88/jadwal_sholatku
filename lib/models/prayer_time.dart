// Model sederhana untuk waktu sholat
class PrayerTime {
  final String name; // e.g., Subuh
  final String time; // e.g., 04:25
  final bool isCurrent; // optional flag

  PrayerTime({
    required this.name,
    required this.time,
    this.isCurrent = false,
  });
}
