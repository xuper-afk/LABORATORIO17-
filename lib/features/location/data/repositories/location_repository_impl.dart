import 'package:geolocator/geolocator.dart';

import '../../domain/repositories/location_repository.dart';
import '../datasources/location_datasource.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationDataSource dataSource;

  LocationRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Position> getCurrentLocation() {
    return dataSource.getCurrentLocation();
  }

  @override
  Stream<Position> watchLocation() {
    return dataSource.watchLocation();
  }
}