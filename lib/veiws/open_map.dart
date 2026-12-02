import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:my_kharcha/constants/app_colors_ext.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:geolocator/geolocator.dart';

class OpenMap extends StatefulWidget {
  const OpenMap({super.key});

  @override
  State<OpenMap> createState() => _OpenMapState();
}

class _OpenMapState extends State<OpenMap> {
  final MapController _mapController = MapController();

  LatLng? _currentLocation;
  final List<LatLng> _stopPoints = [];

  bool _isLoading = false;

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();

      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Location permissions are permanently denied.');
    }

    return await Geolocator.getCurrentPosition();
  }

  Future<void> _goToCurrentLocation() async {
    setState(() {
      _isLoading = true;
    });

    try {
      Position position = await _determinePosition();

      LatLng currentLocation = LatLng(position.latitude, position.longitude);

      setState(() {
        _currentLocation = currentLocation;
      });

      _mapController.move(currentLocation, 16);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FlutterMap(
        mapController: _mapController,

        options: MapOptions(
          initialCenter: const LatLng(24.860966, 66.990501),
          initialZoom: 12,
          minZoom: 8,
          maxZoom: 24,

          onTap: (tapPosition, location) {
            setState(() {
              _stopPoints.add(location);
            });

            print("TAPPED LATLNG ===> $location");
            print("STOP POINTS ===> $_stopPoints");
          },
        ),

        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.app',
          ),

          MarkerLayer(
            markers: [
              if (_currentLocation != null)
                Marker(
                  point: _currentLocation!,
                  child: GestureDetector(
                    onTap: () {
                      print(_currentLocation);
                    },
                    child: Icon(
                      Icons.my_location,
                      color: Colors.green,
                      size: 35,
                    ),
                  ),
                ),
              Marker(
                point: LatLng(24.87336, 67.0966219),
                child: Icon(Icons.location_on, color: Colors.red, size: 50),
              ),
            ],
          ),

          PolylineLayer(
            polylines: [
              if (_currentLocation != null && _stopPoints.isNotEmpty)
                Polyline(
                  points: [
                    _currentLocation!,
                    ..._stopPoints,
                    _currentLocation!,
                  ],
                  strokeWidth: 4,
                  color: Colors.red,
                ),
            ],
          ),

          RichAttributionWidget(
            attributions: [
              TextSourceAttribution(
                'OpenStreetMap contributors',
                onTap: () =>
                    launchUrl(Uri.parse('https://openstreetmap.org/copyright')),
              ),
            ],
          ),
        ],
      ),

      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'zoomIn',

            onPressed: () {
              _mapController.move(
                _mapController.camera.center,
                _mapController.camera.zoom + 1,
              );
            },
            child: Icon(Icons.add, size: 30, color: context.colors.greenBg),
          ),

          const SizedBox(height: 10),

          FloatingActionButton(
            heroTag: 'zoomOut',

            onPressed: () {
              _mapController.move(
                _mapController.camera.center,
                _mapController.camera.zoom - 1,
              );
            },
            child: Icon(Icons.remove, size: 30, color: context.colors.greenBg),
          ),

          SizedBox(height: 10),

          FloatingActionButton(
            heroTag: 'currentLocation',
            onPressed: _isLoading ? null : _goToCurrentLocation,

            child: _isLoading
                ? SizedBox(
                    child: CircularProgressIndicator(
                      color: Colors.greenAccent,
                      strokeWidth: 2,
                    ),
                  )
                : Icon(Icons.my_location, color: context.colors.greenBg),
          ),
        ],
      ),
    );
  }
}
