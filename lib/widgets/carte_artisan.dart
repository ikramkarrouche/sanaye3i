import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class CarteArtisan extends StatelessWidget {
  final double latitude;
  final double longitude;
  final String nom;
  const CarteArtisan({
    super.key,
    required this.latitude,
    required this.longitude,
    required this.nom,
  });

  Widget _carte(LatLng point, {required bool interactive}) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: point,
        initialZoom: 15,
        interactionOptions: InteractionOptions(
          flags: interactive ? InteractiveFlag.all : InteractiveFlag.none,
        ),
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.sanaye3i.sanaye3i',
        ),
        MarkerLayer(
          markers: [
            Marker(
              point: point,
              width: 40,
              height: 40,
              child: const Icon(Icons.location_on, color: Colors.red, size: 40),
            ),
          ],
        ),
        const RichAttributionWidget(
          attributions: [TextSourceAttribution('OpenStreetMap contributors')],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (latitude == 0 && longitude == 0) {
      return const Text('Position non renseignée');
    }
    final point = LatLng(latitude, longitude);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Localisation', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: SizedBox(height: 200, child: _carte(point, interactive: false)),
        ),
        TextButton.icon(
          icon: const Icon(Icons.fullscreen),
          label: const Text('Agrandir la carte'),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => Scaffold(
                appBar: AppBar(title: Text(nom)),
                body: _carte(point, interactive: true),
              ),
            ),
          ),
        ),
      ],
    );
  }
}