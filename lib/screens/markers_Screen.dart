import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MarkersScreen extends StatefulWidget {
  const MarkersScreen({super.key});

  @override
  State<MarkersScreen> createState() => _MarkersScreenState();
}

class _MarkersScreenState extends State<MarkersScreen> {
  final Set<Marker> _markers ={};
  
  void _createMarkers(LatLng point){
    setState(() {
      _markers.add(
          Marker(
          point: point,
          width: 80,
          height: 80,
          anchorPos: AnchorPos.align(AnchorAlign.center),
          builder: (context) => GestureDetector(
            onTap: (){
              final index = _markers.toList().indexWhere((m) => m.point == point);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("you tapped marker #$index\nLat:${point.latitude.toStringAsFixed(5)}Lng${point.longitude.toStringAsFixed(5)}")));
              
              },
            child: Icon(Icons.location_on_outlined, color: Colors.red,),
          )
      )
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Markers Map'),),
      body: FlutterMap(
        options: MapOptions(
        center: LatLng(29.989007607034925, 31.229933468078602),
        zoom: 13.0,
          onTap: (tapPosition, point) => _createMarkers(point)
      ),
        children: [
          TileLayer(urlTemplate: "https://api.maptiler.com/maps/streets/{z}/{x}/{y}.png?key=gsyGUJTM7vxZ4S9kZthW",
            subdomains: ['a', 'b', 'c'],
            userAgentPackageName: 'com.example.maps84',
          ),
          MarkerLayer(
            markers: _markers.toList(),
          )

        ],
      ),
    );
  }
}
