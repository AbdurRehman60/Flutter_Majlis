import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';
import 'package:majlisapp/constants/color_theme.dart';
import 'package:majlisapp/constants/text_theme.dart';

class GetLocationScreen extends StatefulWidget {
  const GetLocationScreen({super.key});

  @override
  State<GetLocationScreen> createState() => _GetLocationScreenState();
}

class _GetLocationScreenState extends State<GetLocationScreen> {
  final Completer<GoogleMapController> _controller = Completer();
  static const CameraPosition _initialCameraPosition = CameraPosition(
    target: LatLng(31.582045, 74.329376),
    zoom: 16,
  );

  final List<Marker> _markers = [];
  String _address = '';

  Future<Position> getUserCurrentLocation() async {
    await Geolocator.requestPermission()
        .then((value) {})
        .onError((error, stackTrace) {
      if (kDebugMode) {
        print("error$error");
      }
    });
    return await Geolocator.getCurrentPosition();
  }

  Future<void> _setCurrentLocation() async {
    Position position = await getUserCurrentLocation();
    final GoogleMapController controller = await _controller.future;
    LatLng currentLatLng = LatLng(position.latitude, position.longitude);

    setState(() {
      _markers.add(
        Marker(
          markerId: const MarkerId('currentLocation'),
          position: currentLatLng,
          infoWindow: const InfoWindow(title: 'Current Location'),
        ),
      );
    });

    await _getAddressFromLatLng(currentLatLng);

    controller.animateCamera(CameraUpdate.newCameraPosition(
      CameraPosition(
        target: currentLatLng,
        zoom: 16,
      ),
    ));
  }

  Future<String> _getAddressFromLatLng(LatLng position) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];

        List<String> addressComponents = [
          place.thoroughfare,
          place.subLocality,
          place.subThoroughfare,
          place.locality,
          place.administrativeArea,
          place.country
        ]
            .where((component) => component != null && component.isNotEmpty)
            .map((component) => component!)
            .toList();

        String address = addressComponents.join(', ');

        setState(() {
          _address = address;
        });

        return address;
      }
      return '';
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return '';
    }
  }

  @override
  void initState() {
    super.initState();
    _setCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Material(
            elevation: 4,
            color: MajlisColorTheme().white,
            borderRadius: BorderRadius.circular(8),
            clipBehavior: Clip.hardEdge,
            child: SizedBox(
              width: 37,
              height: 37,
              child: Icon(
                Icons.arrow_back_ios_rounded,
                color: MajlisColorTheme().darkred,
              ),
            ),
          ),
        ),
        title: Text(
          'Point on Map',
          style: MajlisTextTheme().heading5.copyWith(
                fontWeight: FontWeight.w600,
                color: MajlisColorTheme().darkred,
              ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: GoogleMap(
              initialCameraPosition: _initialCameraPosition,
              markers: Set<Marker>.of(_markers),
              onMapCreated: (GoogleMapController controller) {
                _controller.complete(controller);
              },
              onTap: (LatLng latLng) async {
                setState(() {
                  _markers.clear();
                  _markers.add(Marker(
                    markerId: const MarkerId('selectedLocation'),
                    position: latLng,
                    infoWindow: const InfoWindow(title: 'Selected Location'),
                  ));
                });
                await _getAddressFromLatLng(latLng);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              _address,
              style: MajlisTextTheme().heading6.copyWith(
                    fontWeight: FontWeight.w600,
                    color: MajlisColorTheme().darkred,
                  ),
            ),
          ),
          FloatingActionButton(
            onPressed: () {
              if (_markers.isNotEmpty) {
                Navigator.pop(context, {
                  'position': _markers.first.position,
                  'address': _address,
                });
              } else {
                Navigator.pop(context, null);
              }
            },
            backgroundColor: MajlisColorTheme().darkred,
            child: Icon(
              Icons.check,
              color: MajlisColorTheme().white,
            ),
          ),
        ],
      ),
    );
  }
}
