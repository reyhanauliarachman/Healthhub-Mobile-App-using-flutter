import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;

class OrderTrackingPage extends StatefulWidget {
  final String orderId;

  const OrderTrackingPage({required this.orderId});

  @override
  _OrderTrackingPageState createState() => _OrderTrackingPageState();
}

class _OrderTrackingPageState extends State<OrderTrackingPage> {
  String status = "Pesanan diterima";
  late GoogleMapController mapController;
  List<LatLng> polylineCoordinates = [];
  LatLng driverLocation = LatLng(-6.200000, 106.816666); // Lokasi pengemudi
  LatLng destinationLocation = LatLng(-6.215000, 106.845000); // Lokasi tujuan
  BitmapDescriptor? driverIcon;
  Timer? animationTimer;
  int currentPolylineIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadDriverIcon();
    _initializeDestination();
  }

  void _loadDriverIcon() async {
    driverIcon = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(devicePixelRatio: 2.5),
      'assets/images/icons8-truck-100.png',
    );
    setState(() {});
  }

  void _initializeDestination() async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) {
      print('User is not authenticated');
      return;
    }

    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('orders')
          .where('orderId', isEqualTo: widget.orderId)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        DocumentSnapshot orderDoc = querySnapshot.docs.first;
        final address = orderDoc['address'] ?? 'Alamat tidak tersedia';

        destinationLocation = await getCoordinatesFromAddress(address);
        print('Destination initialized: $destinationLocation');
        setState(() {}); // Perbarui UI setelah mendapatkan koordinat tujuan
      } else {
        print('No document found with orderId: ${widget.orderId}');
      }
    } catch (e) {
      print('Error initializing destination: $e');
    }
  }

  Future<LatLng> getCoordinatesFromAddress(String address) async {
    const apiKey =
        'AIzaSyDJ8uO9v8tpflO-Hb7SxgWGygfKYuNhKpA'; // Ganti dengan API Key Anda
    final url = Uri.parse(
        'https://maps.googleapis.com/maps/api/geocode/json?address=${Uri.encodeComponent(address)}&key=$apiKey');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['status'] == 'OK') {
        final location = data['results'][0]['geometry']['location'];
        return LatLng(location['lat'], location['lng']);
      } else {
        throw Exception('Failed to get coordinates: ${data['status']}');
      }
    } else {
      throw Exception('Failed to fetch geocoding data');
    }
  }

  Future<void> _getRoute() async {
    String apiKey = 'AIzaSyDJ8uO9v8tpflO-Hb7SxgWGygfKYuNhKpA';
    String origin = '${driverLocation.latitude},${driverLocation.longitude}';
    String destination =
        '${destinationLocation.latitude},${destinationLocation.longitude}';
    String url =
        'https://maps.googleapis.com/maps/api/directions/json?origin=$origin&destination=$destination&key=$apiKey';

    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print('Response API Directions: ${data}');
      if (data['status'] == 'OK') {
        _decodePolyline(data['routes'][0]['overview_polyline']['points']);
      } else {
        throw Exception('Failed to load route: ${data['status']}');
      }
    } else {
      throw Exception('Failed to load route');
    }
  }

  void _decodePolyline(String encodedPolyline) {
    PolylinePoints polylinePoints = PolylinePoints();
    List<PointLatLng> points = polylinePoints.decodePolyline(encodedPolyline);

    polylineCoordinates =
        points.map((point) => LatLng(point.latitude, point.longitude)).toList();

    print('Polyline Coordinates: $polylineCoordinates');
    setState(() {});
  }

  void _startDriverAnimation() {
    if (polylineCoordinates.isEmpty) {
      print('No polyline coordinates found');
      return;
    }

    animationTimer?.cancel();
    currentPolylineIndex = 0;

    animationTimer = Timer.periodic(Duration(milliseconds: 500), (timer) {
      if (currentPolylineIndex < polylineCoordinates.length) {
        setState(() {
          driverLocation = polylineCoordinates[currentPolylineIndex];
          currentPolylineIndex++;
        });

        mapController.animateCamera(
          CameraUpdate.newLatLng(driverLocation),
        );
      } else {
        timer.cancel();
        print('Animation completed');
      }
    });
  }

  @override
  void dispose() {
    animationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tracking Pesanan'),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order ID: ${widget.orderId}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Status: $status',
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(height: 16),
                    LinearProgressIndicator(
                      value: _calculateProgress(status),
                      backgroundColor: Colors.grey[200],
                      color: Colors.orange,
                    ),
                    SizedBox(height: 16),
                    Center(
                      child: ElevatedButton(
                        onPressed: _nextStatus,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text("Update Status"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            if (status == "Sedang dikirim")
              Expanded(
                child: GoogleMap(
                  onMapCreated: (GoogleMapController controller) {
                    mapController = controller;
                    print('Map created');
                    if (status == "Sedang dikirim") {
                      _getRoute().then((_) {
                        print('Route fetched successfully');
                        _startDriverAnimation();
                      });
                    }
                  },
                  initialCameraPosition: CameraPosition(
                    target: driverLocation,
                    zoom: 14,
                  ),
                  markers: {
                    if (driverIcon != null)
                      Marker(
                        markerId: MarkerId('driver'),
                        position: driverLocation,
                        icon: driverIcon!,
                      ),
                    Marker(
                      markerId: MarkerId('destination'),
                      position: destinationLocation,
                      infoWindow: InfoWindow(title: 'Tujuan'),
                    ),
                  },
                  polylines: {
                    Polyline(
                      polylineId: PolylineId('route'),
                      points: polylineCoordinates,
                      color: Color.fromARGB(255, 235, 82, 16),
                      width: 5,
                    ),
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _nextStatus() async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) {
      print('User is not authenticated');
      return;
    }

    String newStatus;
    switch (status) {
      case 'Pesanan diterima':
        newStatus = 'Sedang diproses';
        break;
      case 'Sedang diproses':
        newStatus = 'Sedang dikirim';
        break;
      case 'Sedang dikirim':
        newStatus = 'Selesai';
        break;
      default:
        return;
    }

    if (mounted) {
      setState(() {
        status = newStatus;
      });

      try {
        QuerySnapshot querySnapshot = await FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .collection('orders')
            .where('orderId', isEqualTo: widget.orderId)
            .get();

        if (querySnapshot.docs.isNotEmpty) {
          DocumentSnapshot orderDoc = querySnapshot.docs.first;
          final address = orderDoc['address'] ?? 'Alamat tidak tersedia';

          if (newStatus == 'Sedang dikirim') {
            destinationLocation = await getCoordinatesFromAddress(address);
            print('Destination coordinates: $destinationLocation');
          }

          await orderDoc.reference.update({'status': newStatus});
          print('Order status updated to $newStatus successfully.');
        } else {
          print('No document found with orderId: ${widget.orderId}');
        }
      } catch (e) {
        print('Error updating order status: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error updating order status: $e')),
        );
      }
    }
  }

  double _calculateProgress(String status) {
    switch (status) {
      case 'Pesanan diterima':
        return 0.25;
      case 'Sedang diproses':
        return 0.5;
      case 'Sedang dikirim':
        return 0.75;
      case 'Selesai':
        return 1.0;
      default:
        return 0.0;
    }
  }
}
