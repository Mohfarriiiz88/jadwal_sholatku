import '../../models/prayer_time.dart';

abstract class JadwalState {}

class JadwalInitial extends JadwalState {}
class JadwalLoading extends JadwalState {}
class JadwalLoaded extends JadwalState {
  final DateTime date;
  final List<PrayerTime> times;
  JadwalLoaded({required this.date, required this.times});
}
class JadwalError extends JadwalState {
  final String message;
  JadwalError(this.message);
}
