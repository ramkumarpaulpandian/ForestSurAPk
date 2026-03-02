import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_geojson/flutter_map_geojson.dart';
import 'package:latlong2/latlong.dart';
import '../models/forest.dart';

class MapScreen extends StatefulWidget {
  final Forest forest;

  const MapScreen({super.key, required this.forest});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final GeoJsonParser _geoJsonParser = GeoJsonParser();

  List<LatLng> selectedPoints = [];
  bool isDrawing = false;

  @override
  void initState() {
    super.initState();
    _loadGeoJson();
  }

  Future<void> _loadGeoJson() async {
    final data =
    await rootBundle.loadString(widget.forest.geoJsonAsset);
    _geoJsonParser.parseGeoJsonAsString(data);
    setState(() {});
  }

  Map<String, dynamic> _buildGeoJsonPolygon() {
    final coordinates = selectedPoints
        .map((p) => [p.longitude, p.latitude])
        .toList();

    if (coordinates.isNotEmpty) {
      coordinates.add(coordinates.first);
    }

    return {
      "type": "Feature",
      "properties": {
        "forest_id": widget.forest.id,
        "forest_name": widget.forest.name,
        "created_at": DateTime.now().toIso8601String(),
      },
      "geometry": {
        "type": "Polygon",
        "coordinates": [coordinates],
      },
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.forest.name),
      ),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: widget.forest.center,
          initialZoom: widget.forest.zoom,
          onTap: (tapPosition, point) {
            if (!isDrawing) return;
            setState(() {
              selectedPoints.add(point);
            });
          },
        ),
        children: [
          TileLayer(
            urlTemplate:
            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.forest_survey',
          ),

          // Existing forest boundary
          PolygonLayer(polygons: _geoJsonParser.polygons),

          // User drawn polygon
          PolygonLayer(
            polygons: [
              if (selectedPoints.length >= 3)
                Polygon(
                  points: selectedPoints,
                  color: Colors.green.withOpacity(0.4),
                  borderColor: Colors.green,
                  borderStrokeWidth: 3,
                ),
            ],
          ),

          // Tap markers
          MarkerLayer(
            markers: selectedPoints
                .map(
                  (p) => Marker(
                point: p,
                width: 8,
                height: 8,
                child: const Icon(
                  Icons.circle,
                  size: 6,
                  color: Colors.red,
                ),
              ),
            )
                .toList(),
          ),
        ],
      ),

      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton.extended(
            heroTag: 'draw',
            label: Text(isDrawing ? 'Drawing...' : 'Start Drawing'),
            icon: const Icon(Icons.edit),
            onPressed: () {
              setState(() {
                isDrawing = true;
                selectedPoints.clear();
              });
            },
          ),
          const SizedBox(height: 10),
          FloatingActionButton.extended(
            heroTag: 'save',
            label: const Text('Save Area'),
            icon: const Icon(Icons.save),
            backgroundColor: Colors.green,
            onPressed: () {
              if (selectedPoints.length < 3) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Select at least 3 points'),
                  ),
                );
                return;
              }

              final geoJson = _buildGeoJsonPolygon();
              debugPrint(geoJson.toString());

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Area saved'),
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          FloatingActionButton.extended(
            heroTag: 'clear',
            label: const Text('Clear'),
            icon: const Icon(Icons.clear),
            backgroundColor: Colors.red,
            onPressed: () {
              setState(() {
                selectedPoints.clear();
                isDrawing = false;
              });
            },
          ),
        ],
      ),
    );
  }
}
