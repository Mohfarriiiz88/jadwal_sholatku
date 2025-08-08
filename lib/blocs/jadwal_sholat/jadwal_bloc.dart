import 'package:flutter_bloc/flutter_bloc.dart';
import 'jadwal_event.dart';
import 'jadwal_state.dart';
import '../../repositories/prayer_repository.dart';
import '../../models/location_model.dart';

class JadwalBloc extends Bloc<JadwalEvent, JadwalState> {
  final PrayerRepository repository;
  late DateTime _currentDate;
  late LocationModel _location;

  JadwalBloc({required this.repository}) : super(JadwalInitial()) {
    on<LoadJadwal>(_onLoadJadwal);
    on<NextDay>(_onNextDay);
    on<PrevDay>(_onPrevDay);
  }

  Future<void> _onLoadJadwal(LoadJadwal event, Emitter<JadwalState> emit) async {
    emit(JadwalLoading());
    _currentDate = event.date;
    _location = event.location;
    try {
      final times = await repository.fetchPrayerTimes(_currentDate, _location);
      emit(JadwalLoaded(date: _currentDate, times: times));
    } catch (e) {
      emit(JadwalError('Gagal ambil jadwal'));
    }
  }

  void _onNextDay(NextDay event, Emitter<JadwalState> emit) {
    add(LoadJadwal(date: _currentDate.add(const Duration(days: 1)), location: _location));
  }

  void _onPrevDay(PrevDay event, Emitter<JadwalState> emit) {
    add(LoadJadwal(date: _currentDate.subtract(const Duration(days: 1)), location: _location));
  }
}
