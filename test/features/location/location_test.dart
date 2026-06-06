import 'package:flutter_test/flutter_test.dart';
import 'package:artesanias_andinas_lab17/features/location/domain/entities/location_entity.dart';

void main() {
  test('LocationEntity se crea correctamente', () {
    final location = LocationEntity(
      latitude: -13.53195,
      longitude: -71.96746,
      accuracy: 5,
      altitude: 3200,
      speed: 0,
      timestamp: DateTime.now(),
    );

    expect(location.latitude, -13.53195);
    expect(location.longitude, -71.96746);
  });

  test('GPS preciso cuando accuracy <= 50', () {
    final location = LocationEntity(
      latitude: 0,
      longitude: 0,
      accuracy: 10,
      timestamp: DateTime.now(),
    );

    expect(location.isAccurate, true);
  });

  test('GPS impreciso cuando accuracy > 50', () {
    final location = LocationEntity(
      latitude: 0,
      longitude: 0,
      accuracy: 100,
      timestamp: DateTime.now(),
    );

    expect(location.isAccurate, false);
  });
}