import 'package:flutter/material.dart';
import 'package:free_map/fm_map.dart';
import 'package:free_map/free_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:sample_free_map_project/open_street_map.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: OpenStreetMap(onGetLocation: (lng){}),
    );
  }
}

// class HomeScreen extends StatefulWidget {
  

//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   double currentZoom = 12.0;

//   // Define min and max zoom levels
//   static const double minZoom = 2.0;
//   static const double maxZoom = 18.0;

//   // Default center (Doha, Qatar)
//   final LatLng initialCenter = const LatLng(25.186439, 51.373141);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: FlutterMap(children: )
//     );
//   }
// }
