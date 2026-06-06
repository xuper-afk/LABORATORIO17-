import 'package:geolocator/geolocator.dart';

import '../repositories/location_repository.dart';

class WatchLocationUseCase {
  final LocationRepository repository;

  WatchLocationUseCase({
    required this.repository,
  });

  Stream<Position> call() {
    return repository.watchLocation();
  }
}