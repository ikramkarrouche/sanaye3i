import 'package:latlong2/latlong.dart';

// Fichier de D. Version provisoire : renvoie toujours le centre de Casablanca.
class GeocodageService {
  static Future<LatLng?> coordonnees(String quartier, String ville) async {
    return const LatLng(33.5731, -7.5898);
  }
}
