import 'dart:async';
import '../models/prayer_time.dart';
import '../models/location_model.dart';

class PrayerRepository {
  // Simulasi ambil lokasi (di production: gunakan geolocator)
  Future<LocationModel> fetchLocation() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return LocationModel(city: "Jakarta Selatan", latitude: -6.2, longitude: 106.8);
  }

  // Simulasi ambil jadwal sholat untuk tanggal tertentu
  Future<List<PrayerTime>> fetchPrayerTimes(DateTime date, LocationModel location) async {
    await Future.delayed(const Duration(milliseconds: 800));
    // Dummy times — di production ambil dari API (aladhan, prayerapi, dsb.)
    return [
      PrayerTime(name: "Subuh", time: "04:25"),
      PrayerTime(name: "Dzuhur", time: "11:45"),
      PrayerTime(name: "Ashar", time: "15:10"),
      PrayerTime(name: "Maghrib", time: "17:55"),
      PrayerTime(name: "Isya", time: "19:10"),
    ];
  }
}
