import '/models/location_model.dart';

abstract class HomeEvent {}

class HomeRequested extends HomeEvent {}
class RefreshLocation extends HomeEvent {}
