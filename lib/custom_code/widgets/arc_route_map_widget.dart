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

import '/flutter_flow/lat_lng.dart'; // FlutterFlow LatLng struct

import 'dart:math';
import 'dart:ui' as ui;
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;

/// A customizable map widget that draws an arc between origin and destination
/// coordinates, with optional rounded corners, custom markers, and dark mode
/// styling.
class ArcRouteMapWidget extends StatefulWidget {
  /// Starting point of the arc (FlutterFlow LatLng)
  final LatLng origin;

  /// Ending point of the arc (FlutterFlow LatLng)
  final LatLng destination;

  /// Color of the arc line
  final Color routeColor;

  /// Thickness of the arc line
  final double strokeWidth;

  /// Size of the map (width)
  final double width;

  /// Size of the map (height)
  final double height;

  /// Color for the origin marker
  final Color originMarkerColor;

  /// Color for the destination marker
  final Color destinationMarkerColor;

  /// Corner radius for rounding the map's corners
  final double borderRadius;

  /// Whether to apply dark mode style to the map
  final bool darkMode;

  const ArcRouteMapWidget({
    Key? key,
    required this.origin,
    required this.destination,
    this.routeColor = Colors.blue,
    this.strokeWidth = 4.0,
    this.width = double.infinity,
    this.height = 300,
    this.originMarkerColor = Colors.green,
    this.destinationMarkerColor = Colors.red,
    this.borderRadius = 0.0,
    this.darkMode = false,
  }) : super(key: key);

  @override
  State<ArcRouteMapWidget> createState() => _ArcRouteMapWidgetState();
}

class _ArcRouteMapWidgetState extends State<ArcRouteMapWidget> {
  late gmaps.GoogleMapController _controller;
  Set<gmaps.Marker> _markers = {};
  Set<gmaps.Polyline> _polylines = {};
  bool _firstLoad = true;

  gmaps.BitmapDescriptor? _originMarkerIcon;
  gmaps.BitmapDescriptor? _destinationMarkerIcon;

  // Dark mode JSON style
  static const String _darkMapStyle = '''[
  {
    "elementType": "geometry",
    "stylers": [{ "color": "#242f3e" }]
  },
  {
    "elementType": "labels.text.stroke",
    "stylers": [{ "color": "#242f3e" }]
  },
  {
    "elementType": "labels.text.fill",
    "stylers": [{ "color": "#746855" }]
  },
  {
    "featureType": "road",
    "elementType": "geometry",
    "stylers": [{ "color": "#38414e" }]
  },
  {
    "featureType": "road",
    "elementType": "labels.text.fill",
    "stylers": [{ "color": "#9ca5b3" }]
  },
  {
    "featureType": "road",
    "elementType": "labels.icon",
    "stylers": [{ "visibility": "on" }]
  },
  {
    "featureType": "poi",
    "elementType": "labels.text.fill",
    "stylers": [{ "color": "#d59563" }]
  },
  {
    "featureType": "water",
    "elementType": "geometry",
    "stylers": [{ "color": "#17263c" }]
  },
  {
    "featureType": "water",
    "elementType": "labels.text.stroke",
    "stylers": [{ "color": "#17263c" }]
  },
  {
    "featureType": "water",
    "elementType": "labels.text.fill",
    "stylers": [{ "color": "#515c6d" }]
  }
]''';

  @override
  void initState() {
    super.initState();
    _loadCustomMarkers();
  }

  Future<void> _loadCustomMarkers() async {
    _originMarkerIcon = await _createOriginMarker();
    _destinationMarkerIcon = await _createDestinationMarker();
    _setupMapElements();
  }

  Future<gmaps.BitmapDescriptor> _createOriginMarker() async {
    const double w = 38.0, h = 48.0;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final paintOuter = Paint()..color = widget.originMarkerColor;
    final paintWhite = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(w / 2, 19), 19, paintOuter);
    canvas.drawCircle(Offset(w / 2, 19), 5, paintWhite);
    canvas.drawRect(Rect.fromLTWH((w / 2) - 1, 38, 2, 10), paintOuter);
    final pic = recorder.endRecording();
    final img = await pic.toImage(w.toInt(), h.toInt());
    final bd = await img.toByteData(format: ui.ImageByteFormat.png);
    return gmaps.BitmapDescriptor.fromBytes(bd!.buffer.asUint8List());
  }

  Future<gmaps.BitmapDescriptor> _createDestinationMarker() async {
    const double s = 38.0;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final paintOuter = Paint()..color = widget.destinationMarkerColor;
    final paintWhite = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(s / 2, s / 2), s / 2, paintOuter);
    canvas.drawCircle(Offset(s / 2, s / 2), 5, paintWhite);
    final pic = recorder.endRecording();
    final img = await pic.toImage(s.toInt(), s.toInt());
    final bd = await img.toByteData(format: ui.ImageByteFormat.png);
    return gmaps.BitmapDescriptor.fromBytes(bd!.buffer.asUint8List());
  }

  /// Prepares the markers and arc polyline
  void _setupMapElements() {
    if (_originMarkerIcon == null || _destinationMarkerIcon == null) {
      return;
    }
    final gmaps.LatLng start =
        gmaps.LatLng(widget.origin.latitude, widget.origin.longitude);
    final gmaps.LatLng end =
        gmaps.LatLng(widget.destination.latitude, widget.destination.longitude);

    final originMarker = gmaps.Marker(
      markerId: const gmaps.MarkerId('origin'),
      position: start,
      icon: _originMarkerIcon!,
    );
    final destinationMarker = gmaps.Marker(
      markerId: const gmaps.MarkerId('destination'),
      position: end,
      icon: _destinationMarkerIcon!,
    );

    final arcPoints = _createArcPoints(start, end);
    final polyline = gmaps.Polyline(
      polylineId: const gmaps.PolylineId('arc_route'),
      points: arcPoints,
      width: widget.strokeWidth.toInt(),
      color: widget.routeColor,
    );

    setState(() {
      _markers = {originMarker, destinationMarker};
      _polylines = {polyline};
    });
  }

  /// Calculates a simple Bezier arc between two points
  List<gmaps.LatLng> _createArcPoints(gmaps.LatLng start, gmaps.LatLng end,
      {double arcIntensity = 0.2, int steps = 50}) {
    final lat1 = start.latitude;
    final lng1 = start.longitude;
    final lat2 = end.latitude;
    final lng2 = end.longitude;
    final midLat = (lat1 + lat2) / 2;
    final midLng = (lng1 + lng2) / 2;
    final dLat = lat2 - lat1;
    final dLng = lng2 - lng1;
    final perpLat = -dLng * arcIntensity;
    final perpLng = dLat * arcIntensity;
    final ctrlLat = midLat + perpLat;
    final ctrlLng = midLng + perpLng;

    final pts = <gmaps.LatLng>[];
    for (int i = 0; i <= steps; i++) {
      final t = i / steps;
      final omt = 1 - t;
      final lat = omt * omt * lat1 + 2 * omt * t * ctrlLat + t * t * lat2;
      final lng = omt * omt * lng1 + 2 * omt * t * ctrlLng + t * t * lng2;
      pts.add(gmaps.LatLng(lat, lng));
    }
    return pts;
  }

  /// Adjusts camera to fit both origin and destination and the arc
  void _fitArcBounds() async {
    final points = _polylines.first.points;
    if (points.isEmpty) return;
    double minLat = points.first.latitude;
    double maxLat = minLat;
    double minLng = points.first.longitude;
    double maxLng = minLng;
    for (final p in points) {
      minLat = min(minLat, p.latitude);
      maxLat = max(maxLat, p.latitude);
      minLng = min(minLng, p.longitude);
      maxLng = max(maxLng, p.longitude);
    }
    final bounds = gmaps.LatLngBounds(
      southwest: gmaps.LatLng(minLat, minLng),
      northeast: gmaps.LatLng(maxLat, maxLng),
    );
    _controller.animateCamera(gmaps.CameraUpdate.newLatLngBounds(bounds, 50));
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      child: SizedBox(
        width: widget.width,
        height: widget.height,
        child: gmaps.GoogleMap(
          initialCameraPosition: gmaps.CameraPosition(
            target:
                gmaps.LatLng(widget.origin.latitude, widget.origin.longitude),
            zoom: 12,
          ),
          markers: _markers,
          polylines: _polylines,
          onMapCreated: (controller) {
            _controller = controller;
            if (widget.darkMode) {
              _controller.setMapStyle(_darkMapStyle);
            }
            if (_firstLoad) {
              _fitArcBounds();
              _firstLoad = false;
            }
          },
          rotateGesturesEnabled: false,
          tiltGesturesEnabled: false,
          myLocationButtonEnabled: false,
        ),
      ),
    );
  }
}

// End custom widget code
