import 'package:flutter/material.dart';
import '../../domain/entities/location_entity.dart';

class LocationCard extends StatelessWidget {
  final LocationEntity location;

  const LocationCard({
    super.key,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Row(
              children: [
                Icon(Icons.gps_fixed, color: Colors.blue),
                SizedBox(width: 8),
                Text(
                  'Información GPS',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            _dataRow(
              'Latitud',
              location.latitude.toStringAsFixed(6),
            ),

            _dataRow(
              'Longitud',
              location.longitude.toStringAsFixed(6),
            ),

            _dataRow(
              'Precisión',
              '${location.accuracy.toStringAsFixed(1)} m',
            ),

            _dataRow(
              'Altitud',
              '${location.altitude.toStringAsFixed(1)} m',
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Icon(
                  location.isAccurate
                      ? Icons.check_circle
                      : Icons.warning,
                  color: location.isAccurate
                      ? Colors.green
                      : Colors.orange,
                ),
                const SizedBox(width: 8),
                Text(
                  location.isAccurate
                      ? 'GPS preciso'
                      : 'GPS impreciso',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _dataRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}