import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class PolygonScreen extends StatefulWidget {
  const PolygonScreen({super.key});

  @override
  State<PolygonScreen> createState() => _PolygonScreenState();
}

class _PolygonScreenState extends State<PolygonScreen> {

  final Set<LatLng> _polygons = {};
   @override
  void initState() {
    super.initState();
    _createPolygon();
  }
  void _createPolygon(){
     _polygons.addAll(
       [
         LatLng(30.063028481204032, 31.260862024767096),
         LatLng(30.063028481204032, 31.260862024767096),
         LatLng(30.063028481204032, 31.260862024767096),
         LatLng(30.063028481204032, 31.260862024767096),

       ]
     );
  }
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
          PolygonLayer(
            polygons: [
              Polygon(points: _polygons.toList(), borderColor: Colors.red, borderStrokeWidth: 2)
            ],
          )

        ],
      ),
    );
  }
}
