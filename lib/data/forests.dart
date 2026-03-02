import '../models/forest.dart';
import 'package:latlong2/latlong.dart';

final List<Forest> forests = [
  Forest(
    id: 'sathyamangalam',
    name: 'Sathyamangalam Tiger Reserve',
    geoJsonAsset: 'assets/maps/sathyamangalam_forest.geojson',
    center: LatLng(11.1, 77.3),
    zoom: 9,
  ),
  Forest(
    id: 'mudumalai',
    name: 'Mudumalai Tiger Reserve',
    geoJsonAsset: 'assets/maps/mudumalai_forest.geojson',
    center: LatLng(11.6, 76.5),
    zoom: 10,
  ),
];
