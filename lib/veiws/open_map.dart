import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';

import '../constants/app_colors_ext.dart';

class OpenMap extends StatefulWidget {
  const OpenMap({super.key});

  @override
  State<OpenMap> createState() => _OpenMapState();
}

class _OpenMapState extends State<OpenMap> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Map",
          style: GoogleFonts.plusJakartaSans(
            color: context.colors.greyTxt,
            fontSize: 35,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: FlutterMap(
        options: const MapOptions(
          initialCenter: LatLng(24.8859375, 67.1188125),
          initialZoom: 12,
          minZoom: 8,
          maxZoom: 24,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.kharcha.app',
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: LatLng(24.8859375, 67.1188125),
                child: Icon(Icons.location_on, color: Colors.red, size: 50),
              ),
              Marker(
                point: LatLng(24.8778346, 67.1192733),
                child: Icon(Icons.location_on, color: Colors.red, size: 50),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
