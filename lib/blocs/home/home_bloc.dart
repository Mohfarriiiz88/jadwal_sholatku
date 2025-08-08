import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_event.dart';
import 'home_state.dart';
import '../../repositories/prayer_repository.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final PrayerRepository repository;

  HomeBloc({required this.repository}) : super(HomeInitial()) {
    on<HomeRequested>(_onRequested);
    on<RefreshLocation>(_onRefresh);
  }

  Future<void> _onRequested(HomeRequested event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final location = await repository.fetchLocation();
      emit(HomeLoaded(location: location, date: DateTime.now()));
    } catch (e) {
      emit(HomeError('Gagal mengambil data lokasi'));
    }
  }

  Future<void> _onRefresh(RefreshLocation event, Emitter<HomeState> emit) async {
    // bisa reuse logic di atas atau fetch ulang
    add(HomeRequested());
  }
}
