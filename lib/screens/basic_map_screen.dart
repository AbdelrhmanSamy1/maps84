import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class BasicMapScreen extends StatelessWidget {
  const BasicMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Basic Map'),),
      body: FlutterMap(
          options: MapOptions(
            center: LatLng(29.989007607034925, 31.229933468078602),
            zoom: 13.0,
          ),
        children: [
          TileLayer(urlTemplate: "https://api.maptiler.com/maps/streets/{z}/{x}/{y}.png?key=gsyGUJTM7vxZ4S9kZthW",
          subdomains: ['a', 'b', 'c'],
            userAgentPackageName: 'com.example.maps84',
          ),

        ],
      ),
    );
  }
}
