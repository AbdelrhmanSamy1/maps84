

import 'package:latlong2/latlong.dart';

class MapConstants {
  static LatLng cairoLocation = LatLng(29.989007607034925, 31.229933468078602);
  static LatLng alexandriaLocation = LatLng(29.989007607034925, 31.229933468078602);

  static const double defaultZoom = 12.0;

  static Map<String, LatLng> famousPlaces = {
    'Egyptian Museum': LatLng(30.048344535679558, 31.23347427529813),
    'Pyramids of giza': LatLng(29.979533923273372, 31.13362979305556),
  };
}