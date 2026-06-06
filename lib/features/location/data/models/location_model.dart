// lib/features/location/data/models/location_model.dart

import '../../domain/entities/location_entity.dart';

class LocationModel extends LocationEntity {
  const LocationModel({
    required super.latitude,
    required super.longitude,
    required super.accuracy,
    required super.altitude,
    required super.speed,
    required super.timestamp,
  });

  factory LocationModel.fromPosition({
    required double latitude,
    required double longitude,
    required double accuracy,
    required double altitude,
    required double speed,
  }) {
    return LocationModel(
      latitude: latitude,
      longitude: longitude,
      accuracy: accuracy,
      altitude: altitude,
      speed: speed,
      timestamp: DateTime.now(),
    );
  }
}