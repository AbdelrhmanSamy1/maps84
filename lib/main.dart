import 'package:flutter/material.dart';
import 'package:maps84/screens/basic_map_screen.dart';
import 'package:maps84/screens/markers_Screen.dart';
import 'package:maps84/screens/polygon_screen.dart';
import 'package:maps84/screens/polyline_screen.dart';
import 'package:maps84/screens/user_location_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    BasicMapScreen(),
    MarkersScreen(),
    UserLocationScreen(),
    PolylineScreen(),
    PolygonScreen(),

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.map,), label: "Basic"),
            BottomNavigationBarItem(icon: Icon(Icons.place,), label: "Markers"),
            BottomNavigationBarItem(icon: Icon(Icons.my_location,), label: "Location"),
            BottomNavigationBarItem(icon: Icon(Icons.timeline,), label: "Polyline"),
            BottomNavigationBarItem(icon: Icon(Icons.pentagon,), label: "Polygon"),
          ]
      ),
    );
  }
}