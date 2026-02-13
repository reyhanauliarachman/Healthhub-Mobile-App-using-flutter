// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

// class MapTestPage extends StatefulWidget {
//   @override
//   _MapTestPageState createState() => _MapTestPageState();
// }

// class _MapTestPageState extends State<MapTestPage> {
//   // Define initial camera position (Jakarta, Indonesia)
//   static const CameraPosition _initialCameraPosition = CameraPosition(
//     target: LatLng(-6.200000, 106.816666), // Jakarta
//     zoom: 12.0,
//   );

//   late GoogleMapController _googleMapController;

//   @override
//   void dispose() {
//     _googleMapController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Google Maps Test"),
//       ),
//       body: GoogleMap(
//         initialCameraPosition: _initialCameraPosition,
//         onMapCreated: (controller) => _googleMapController = controller,
//         markers: {
//           Marker(
//             markerId: MarkerId("jakarta"),
//             position: LatLng(-6.200000, 106.816666),
//             infoWindow: InfoWindow(
//               title: "Marker in Jakarta",
//               snippet: "A cool place to visit!",
//             ),
//           ),
//         },
//       ),
//     );
//   }
// }
