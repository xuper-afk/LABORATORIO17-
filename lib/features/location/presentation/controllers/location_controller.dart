import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/di/injection_container.dart';
import '../../domain/usecases/get_current_location_usecase.dart';
import '../../domain/usecases/watch_location_usecase.dart';

// Permisos GPS
final locationPermProvider = FutureProvider<bool>((ref) async {
  bool serviceEnabled =
      await Geolocator.isLocationServiceEnabled();

  if (!serviceEnabled) {
    return false;
  }

  LocationPermission permission =
      await Geolocator.checkPermission();

  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
  }

  return permission == LocationPermission.always ||
      permission == LocationPermission.whileInUse;
});

// Ubicación actual
final currentLocationProvider =
    FutureProvider<Position>((ref) async {
  final useCase = sl<GetCurrentLocationUseCase>();

  return await useCase();
});

// Stream GPS en tiempo real
final locationStreamProvider =
    StreamProvider<Position>((ref) {
  final useCase = sl<WatchLocationUseCase>();

  return useCase();
});

// Historial de ubicaciones
final locationHistoryProvider =
    StateProvider<List<Position>>((ref) => []);