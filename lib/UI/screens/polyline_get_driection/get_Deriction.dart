// ignore_for_file: deprecated_member_use

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';
import 'package:majlisapp/constants/constants_export.dart';
import 'package:url_launcher/url_launcher.dart';

class GetDrictionCurrentLoction extends StatefulWidget {
  final LatLng destination;

  const GetDrictionCurrentLoction({super.key, required this.destination});

  @override
  State<GetDrictionCurrentLoction> createState() =>
      _GetDrictionCurrentLoctionState();
}

class _GetDrictionCurrentLoctionState extends State<GetDrictionCurrentLoction> {
  final Completer<GoogleMapController> _controller = Completer();
  static const CameraPosition _initialCameraPosition = CameraPosition(
    target: LatLng(31.582045, 74.329376),
    zoom: 14,
  );

  final List<Marker> _markers = [];
  final List<Polyline> _polylines = [];
  String _address = '';
  LatLng? _currentLatLng;
  double? _distance;

  Future<Position> getUserCurrentLocation() async {
    await Geolocator.requestPermission();
    return await Geolocator.getCurrentPosition();
  }

  Future<void> _setCurrentLocation() async {
    Position position = await getUserCurrentLocation();
    final GoogleMapController controller = await _controller.future;
    LatLng currentLatLng = LatLng(position.latitude, position.longitude);

    setState(() {
      _currentLatLng = currentLatLng;
      _markers.add(
        Marker(
          markerId: const MarkerId('currentLocation'),
          position: currentLatLng,
          infoWindow: const InfoWindow(title: 'Current Location'),
        ),
      );
      _markers.add(
        Marker(
          markerId: const MarkerId('destination'),
          position: widget.destination,
          infoWindow: const InfoWindow(title: 'Destination'),
        ),
      );
      _polylines.add(
        Polyline(
          polylineId: const PolylineId('route'),
          points: [currentLatLng, widget.destination],
          color: Colors.blue,
          width: 5,
        ),
      );
      _distance = Geolocator.distanceBetween(
            currentLatLng.latitude,
            currentLatLng.longitude,
            widget.destination.latitude,
            widget.destination.longitude,
          ) /
          1000;
    });

    await _getAddressFromLatLng(currentLatLng);

    controller.animateCamera(CameraUpdate.newCameraPosition(
      CameraPosition(
        target: currentLatLng,
        zoom: 14,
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

  Future<void> _openGoogleMapsDirections() async {
    if (_currentLatLng != null) {
      final Uri googleMapsUrl = Uri.parse(
          'https://www.google.com/maps/dir/?api=1&origin=${_currentLatLng!.latitude},${_currentLatLng!.longitude}&destination=${widget.destination.latitude},${widget.destination.longitude}&travelmode=driving');

      if (await canLaunch(googleMapsUrl.toString())) {
        await launch(googleMapsUrl.toString());
      } else {
        throw 'Could not launch $googleMapsUrl';
      }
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
        title: Text('Get Driections',
            style: MajlisTextTheme().heading5.copyWith(
                  fontWeight: FontWeight.w600,
                  color: MajlisColorTheme().darkred,
                )),
      ),
      body: Column(
        children: [
          Expanded(
            child: GoogleMap(
              initialCameraPosition: _initialCameraPosition,
              markers: Set<Marker>.of(_markers),
              polylines: Set<Polyline>.of(_polylines),
              onMapCreated: (GoogleMapController controller) {
                _controller.complete(controller);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(_address,
                    style: MajlisTextTheme().heading7.copyWith(
                          fontWeight: FontWeight.w600,
                          color: MajlisColorTheme().darkred,
                        )),
                if (_distance != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text('Distance: ${_distance!.toStringAsFixed(2)} km',
                        style: MajlisTextTheme().heading6.copyWith(
                              fontWeight: FontWeight.w600,
                              color: MajlisColorTheme().darkred,
                            )),
                  ),
                FloatingActionButton(
                  onPressed: _openGoogleMapsDirections,
                  backgroundColor: MajlisColorTheme().darkred,
                  child: Icon(
                    Icons.directions,
                    color: MajlisColorTheme().white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      backgroundColor: MajlisColorTheme().tracesofember,
    );
  }
}
