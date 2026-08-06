// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;

/// JSON de estilo nocturno para el mapa (calles, agua, edificios, POI)
const String _darkMapStyle = '''[
  { "elementType": "geometry", "stylers": [{ "color": "#242f3e" }] },
  { "elementType": "labels.text.fill", "stylers": [{ "color": "#746855" }] },
  { "elementType": "labels.text.stroke", "stylers": [{ "color": "#242f3e" }] },
  { "featureType": "administrative.locality", "elementType": "labels.text.fill", "stylers": [{ "color": "#d59563" }] },
  { "featureType": "poi", "elementType": "labels.text.fill", "stylers": [{ "color": "#d59563" }] },
  { "featureType": "poi.park", "elementType": "geometry", "stylers": [{ "color": "#263c3f" }] },
  { "featureType": "poi.park", "elementType": "labels.text.fill", "stylers": [{ "color": "#6b9a76" }] },
  { "featureType": "road", "elementType": "geometry", "stylers": [{ "color": "#38414e" }] },
  { "featureType": "road", "elementType": "geometry.stroke", "stylers": [{ "color": "#212a37" }] },
  { "featureType": "road", "elementType": "labels.text.fill", "stylers": [{ "color": "#9ca5b3" }] },
  { "featureType": "road.highway", "elementType": "geometry", "stylers": [{ "color": "#746855" }] },
  { "featureType": "road.highway", "elementType": "geometry.stroke", "stylers": [{ "color": "#1f2835" }] },
  { "featureType": "road.highway", "elementType": "labels.text.fill", "stylers": [{ "color": "#f3d19c" }] },
  { "featureType": "transit", "elementType": "geometry", "stylers": [{ "color": "#2f3948" }] },
  { "featureType": "transit.station", "elementType": "labels.text.fill", "stylers": [{ "color": "#d59563" }] },
  { "featureType": "water", "elementType": "geometry", "stylers": [{ "color": "#17263c" }] },
  { "featureType": "water", "elementType": "labels.text.fill", "stylers": [{ "color": "#515c6d" }] },
  { "featureType": "water", "elementType": "labels.text.stroke", "stylers": [{ "color": "#17263c" }] }
]''';

class ShareTripMaps extends StatefulWidget {
  final ServiciosRecord servicio;
  final double width;
  final double height;
  final Color circleColor;
  final Color iconColor;
  final Future<dynamic> Function()? onServiceDeleted;

  const ShareTripMaps({
    Key? key,
    required this.servicio,
    required this.width,
    required this.height,
    this.circleColor = Colors.red,
    this.iconColor = Colors.white,
    this.onServiceDeleted,
  }) : super(key: key);

  @override
  _ShareTripMapsState createState() => _ShareTripMapsState();
}

class _ShareTripMapsState extends State<ShareTripMaps> {
  late gmaps.GoogleMapController _mapController;
  StreamSubscription<DocumentSnapshot>? _serviceSub;
  StreamSubscription<DocumentSnapshot>? _driverSub;
  gmaps.BitmapDescriptor? _driverDescriptor;
  gmaps.Marker? _driverMarker;
  bool _firstCenter = false;
  bool _isDark = false;

  @override
  void initState() {
    super.initState();
    _listenService();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _generateDriverDescriptor();
      _listenDriverLocation();
    });
  }

  @override
  void dispose() {
    _serviceSub?.cancel();
    _driverSub?.cancel();
    super.dispose();
  }

  void _listenService() {
    _serviceSub = widget.servicio.reference.snapshots().listen((snap) {
      if (!snap.exists) {
        widget.onServiceDeleted?.call();
        _serviceSub?.cancel();
      }
    });
  }

  Future<void> _generateDriverDescriptor() async {
    final screenW = MediaQuery.of(context).size.width;
    final radius = kIsWeb ? (screenW < 400 ? 8.0 : 14.0) : 20.0;
    final size = (radius * 2).toInt();
    final rec = ui.PictureRecorder();
    final canvas = Canvas(rec);
    final center = Offset(radius, radius);
    canvas.drawCircle(center, radius, Paint()..color = widget.circleColor);

    const iconData = Icons.directions_car;
    final paraStyle = ui.ParagraphStyle(
      textAlign: TextAlign.center,
      fontSize: radius * (kIsWeb ? 0.9 : 1.2),
    );
    final txtStyle = ui.TextStyle(
      color: widget.iconColor,
      fontFamily: iconData.fontFamily,
    );
    final builder = ui.ParagraphBuilder(paraStyle)
      ..pushStyle(txtStyle)
      ..addText(String.fromCharCode(iconData.codePoint));
    final para = builder.build()
      ..layout(ui.ParagraphConstraints(width: size.toDouble()));
    canvas.drawParagraph(para, Offset(0, radius - para.height / 2));

    final pic = rec.endRecording();
    final img = await pic.toImage(size, size);
    final bd = await img.toByteData(format: ui.ImageByteFormat.png);
    if (bd != null) {
      setState(() {
        _driverDescriptor =
            gmaps.BitmapDescriptor.fromBytes(bd.buffer.asUint8List());
        if (_driverMarker != null) {
          _driverMarker = _driverMarker!.copyWith(iconParam: _driverDescriptor);
        }
      });
    }
  }

  void _listenDriverLocation() {
    final driverRef = widget.servicio.idconductor;
    if (driverRef == null) return;
    final docRef = FirebaseFirestore.instance
        .collection('driverLocations')
        .doc(driverRef.id);
    _driverSub = docRef.snapshots().listen((snap) {
      final geo = (snap.data()?['position']?['geopoint']) as GeoPoint?;
      if (geo == null || _driverDescriptor == null) return;
      final pos = gmaps.LatLng(geo.latitude, geo.longitude);
      setState(() {
        _driverMarker = gmaps.Marker(
          markerId: const gmaps.MarkerId('driver'),
          position: pos,
          icon: _driverDescriptor!,
        );
      });
      if (!_firstCenter) {
        _mapController.animateCamera(
          gmaps.CameraUpdate.newLatLngZoom(pos, 16),
        );
        _firstCenter = true;
      } else {
        _mapController.animateCamera(
          gmaps.CameraUpdate.newLatLng(pos),
        );
      }
    });
  }

  void _recenter() {
    if (_driverMarker != null) {
      _mapController.animateCamera(
        gmaps.CameraUpdate.newLatLng(_driverMarker!.position),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = MediaQuery.of(context).platformBrightness;
    final nowDark = brightness == Brightness.dark;
    if (_isDark != nowDark) {
      _isDark = nowDark;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _mapController.setMapStyle(_isDark ? _darkMapStyle : null);
        _generateDriverDescriptor();
      });
    }

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(children: [
        gmaps.GoogleMap(
          initialCameraPosition: const gmaps.CameraPosition(
            target: gmaps.LatLng(0, 0),
            zoom: 16,
          ),
          markers: _driverMarker != null ? {_driverMarker!} : {},
          onMapCreated: (ctrl) {
            _mapController = ctrl;
            _mapController.setMapStyle(_isDark ? _darkMapStyle : null);
            // Centrar al crear si ya tenemos marcador
            if (_driverMarker != null && !_firstCenter) {
              _mapController.animateCamera(
                gmaps.CameraUpdate.newLatLngZoom(_driverMarker!.position, 16),
              );
              _firstCenter = true;
            }
          },
          zoomControlsEnabled: false,
          compassEnabled: false,
          mapToolbarEnabled: false,
          myLocationButtonEnabled: false,
          scrollGesturesEnabled: true,
          zoomGesturesEnabled: true,
          rotateGesturesEnabled: false,
          tiltGesturesEnabled: false,
        ),
        Positioned(
          bottom: 80,
          right: 12,
          child: FloatingActionButton(
            mini: true,
            backgroundColor: _isDark ? Colors.white70 : Colors.black54,
            onPressed: _recenter,
            child: Icon(
              Icons.my_location,
              color: _isDark ? Colors.black : Colors.white,
            ),
          ),
        ),
      ]),
    );
  }
}
