import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../../services/location_service.dart';
import '../../domain/entities/location_entity.dart';
import '../widgets/location_card.dart';
import '../widgets/gps_track_map.dart';
import 'package:go_router/go_router.dart';

class LocationPage extends StatefulWidget {
  const LocationPage({super.key});

  @override
  State<LocationPage> createState() => _LocationPageState();
}

class _LocationPageState extends State<LocationPage> {
  final LocationService _locationService = LocationService();

  LocationEntity? _currentLocation;
  String? _errorMessage;

  Future<void> _getLocation() async {
    try {
      final Position position =
          await _locationService.getCurrentLocation();

      setState(() {
        _errorMessage = null;

        _currentLocation = LocationEntity(
          latitude: position.latitude,
          longitude: position.longitude,
          accuracy: position.accuracy,
          altitude: position.altitude,
          speed: position.speed,
          timestamp: DateTime.now(),
        );
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _getLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: const Text('GPS - Lab 17'),
  leading: IconButton(
    icon: const Icon(Icons.arrow_back),
    onPressed: () => context.go('/products'),
  ),
),
      body: _errorMessage != null
          ? Center(
              child: Text(_errorMessage!),
            )
          : _currentLocation == null
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      LocationCard(
                        location: _currentLocation!,
                      ),

                      GpsTrackMap(
                        latitude: _currentLocation!.latitude,
                        longitude: _currentLocation!.longitude,
                      ),
                    ],
                  ),
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: _getLocation,
        child: const Icon(Icons.location_on),
      ),
    );
  }
}