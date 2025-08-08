import '../../models/location_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}
class HomeLoading extends HomeState {}
class HomeLoaded extends HomeState {
  final LocationModel location;
  final DateTime date;

  HomeLoaded({required this.location, required this.date});
}
class HomeError extends HomeState {
  final String message;
  HomeError(this.message);
}
