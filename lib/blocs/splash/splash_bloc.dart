import 'dart:async';
import 'splash_event.dart';
import 'splash_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(SplashInitial()) {
    on<SplashStarted>(_onStarted);
  }

  Future<void> _onStarted(SplashStarted event, Emitter<SplashState> emit) async {
    emit(SplashLoading());
    // Simulasi inisialisasi app (load fonts, local storage, auth check)
    await Future.delayed(const Duration(seconds: 2));
    emit(SplashLoaded());
  }
}
