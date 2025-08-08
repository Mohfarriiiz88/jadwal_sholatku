import 'dart:async';
import '../models/location_model.dart';

// Service ini hanya stub; di production gunakan package geolocator
class LocationService {
  Future<LocationModel> getCurrentLocation() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return LocationModel(city: "Jakarta Selatan", latitude: -6.2, longitude: 106.8);
  }
}
