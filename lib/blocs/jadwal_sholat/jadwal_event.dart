import '../../models/location_model.dart';

abstract class JadwalEvent {}

class LoadJadwal extends JadwalEvent {
  final DateTime date;
  final LocationModel location;
  LoadJadwal({required this.date, required this.location});
}

class NextDay extends JadwalEvent {}
class PrevDay extends JadwalEvent {}
