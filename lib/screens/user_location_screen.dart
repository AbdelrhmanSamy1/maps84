import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:permission_handler/permission_handler.dart';

class UserLocationScreen extends StatefulWidget {
  const UserLocationScreen({super.key});

  @override
  State<UserLocationScreen> createState() => _UserLocationScreenState();
}

class _UserLocationScreenState extends State<UserLocationScreen> {
  LatLng? _currentPosition;
  final Set<Marker> _markers = {};
  MapController controller = MapController();

  @override
  void initState() {
    super.initState();
    _requestLocationPermission();
  }

  Future<void> _requestLocationPermission() async{
    final status = await Permission.location.request();
    if(status.isGranted){
      _getCurrentLocation();
    }
  }
  Future<void> _getCurrentLocation() async{
    try{
      final position = await Geolocator.getCurrentPosition();
      _currentPosition = LatLng(position.latitude, position.longitude);
      _moveToCurrentLocation();
    } catch(e){
      print("error getting location $e");
    }
  }
  void _moveToCurrentLocation(){
    if(_currentPosition != null){
      setState(() {
        _markers.clear();
        _markers.add(Marker(point: _currentPosition!, builder: (context) => Icon(Icons.location_on_outlined, color: Colors.green,)));
      });
      controller.move(_currentPosition!, 17);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Markers Map'),),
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
          MarkerLayer(
            markers: _markers.toList(),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _moveToCurrentLocation,
        child: Icon(Icons.my_location, color: Colors.blue,),
      ),
    );
  }
}
