import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class PolylineScreen extends StatefulWidget {
  const PolylineScreen({super.key});

  @override
  State<PolylineScreen> createState() => _PolylineScreenState();
}

class _PolylineScreenState extends State<PolylineScreen> {
  final Set<LatLng> _polylines = {};

  void _createPolyLines(LatLng point){
    setState(() {
      _polylines.add(point);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Basic Map'),),
      body: FlutterMap(
        options: MapOptions(
          center: LatLng(29.989007607034925, 31.229933468078602),
          zoom: 13.0,
          onTap: (tapPosition, point){
            _createPolyLines(point);
          }
        ),
        children: [
          TileLayer(urlTemplate: "https://api.maptiler.com/maps/streets/{z}/{x}/{y}.png?key=gsyGUJTM7vxZ4S9kZthW",
            subdomains: ['a', 'b', 'c'],
            userAgentPackageName: 'com.example.maps84',
          ),
          PolylineLayer(
            polylines: [
              Polyline(points: _polylines.toList(), color: Colors.blue, strokeWidth: 4),
            ],
          )

        ],
      ),
    );
  }
}
