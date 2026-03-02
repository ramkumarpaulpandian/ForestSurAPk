import 'package:latlong2/latlong.dart';

class Forest {
  final String id;
  final String name;
  final String geoJsonAsset;
  final LatLng center;
  final double zoom;

  Forest({
    required this.id,
    required this.name,
    required this.geoJsonAsset,
    required this.center,
    required this.zoom,
  });
}
