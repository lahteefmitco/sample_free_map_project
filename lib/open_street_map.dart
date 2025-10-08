import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';


class OpenStreetMap extends StatefulWidget {
  final Function(LatLng?) onGetLocation;
  const OpenStreetMap({super.key, required this.onGetLocation});

  @override
  State<OpenStreetMap> createState() => _OpenStreetMapState();
}

class _OpenStreetMapState extends State<OpenStreetMap> {
  LatLng? _selectedPoint;
  final MapController _mapController = MapController();
  double _currentZoom = 13.0;
  bool _mapReady = false;

  // Define min and max zoom levels
  static const double _minZoom = 2.0;
  static const double _maxZoom = 18.0;

  void _zoomIn() {
    if (!_mapReady) return;
    setState(() {
      if (_currentZoom < _maxZoom) {
        _currentZoom += 1.0;
        try {
          _mapController.move(_mapController.camera.center, _currentZoom);
        } catch (e) {
          log("Error on on zoom in $e");
        }
      }
    });
  }

  void _zoomOut() {
    if (!_mapReady) return;
    setState(() {
      if (_currentZoom > _minZoom) {
        _currentZoom -= 1.0;
        try {
          _mapController.move(_mapController.camera.center, _currentZoom);
        } catch (e) {
          log("Error on on zoom out $e");
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                FlutterMap(
                  mapController: _mapController, // Assign the controller
                  options: MapOptions(
                    initialCenter: const LatLng(
                      25.186439,
                      51.373141,
                    ), // Default Doha
                    initialZoom: _currentZoom,
                    minZoom: _minZoom, // Set min zoom
                    maxZoom: _maxZoom, // Set max zoom
                    onMapReady: () {
                      setState(() {
                        _mapReady = true;
                      });
                    },
                    onTap: (tapPosition, point) {
                      setState(() {
                        _selectedPoint = point;
                      });
                    },
                    interactionOptions: const InteractionOptions(
                      flags: InteractiveFlag.all, // Enable drag + zoom + rotate
                    ),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                      subdomains: const ['a', 'b', 'c'],
                    ),
                    if (_selectedPoint != null)
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: _selectedPoint!,
                            width: 40,
                            height: 40,
                            child: const Icon(
                              Icons.location_pin,
                              color: Colors.red,
                              size: 40,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),

                /// Zoom buttons
                Positioned(
                  bottom: 20,
                  right: 10,
                  child: Column(
                    children: [
                      _buildZoomButton(Icons.add, _zoomIn),
                      const SizedBox(height: 8),
                      _buildZoomButton(Icons.remove, _zoomOut),
                    ],
                  ),
                ),

                Positioned(
                  top: 20,
                  right: 10,
                  child: SizedBox(
                    width: 300,
                    child: TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        fillColor: Colors.white,
                        filled: true,
                        suffixIcon: IconButton(onPressed: (){},icon: Icon(Icons.search),)
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          if (_selectedPoint != null)
            Container(
              width: double.infinity,
              height: 100,
              color: Colors.red,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Latitude:",
                        style: TextStyle(fontSize: 12, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        _selectedPoint!.latitude.toStringAsFixed(6),
                        style: TextStyle(fontSize: 12, color: Colors.white),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Longitude:",
                        style: TextStyle(fontSize: 12, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        _selectedPoint!.longitude.toStringAsFixed(6),
                        style: TextStyle(fontSize: 12, color: Colors.white),
                      ),
                    ],
                  ),
                  FilledButton(
                    onPressed: () {
                      widget.onGetLocation(_selectedPoint);
                      Navigator.pop(context);
                    },
                    child: const Text("Accept"),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  /// Reusable button
  Widget _buildZoomButton(IconData icon, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 40,
        height: 40,
        decoration: const BoxDecoration(
          color: Colors.black38, // Semi-transparent
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }

  @override
  void dispose() {
    _mapController
        .dispose(); // Dispose of the controller to prevent memory leaks
    super.dispose();
  }
}