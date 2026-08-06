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

import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:async';
import 'dart:ui' as ui;
import 'dart:convert';
import 'dart:math' as math;
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_polyline_points_plus/flutter_polyline_points_plus.dart';

/// JSON de estilo nocturno para el mapa
const String _darkMapStyle = '''[
  { "elementType": "geometry", "stylers": [{ "color": "#242f3e" }] },
  { "elementType": "labels.text.fill", "stylers": [{ "color": "#746855" }] },
  { "elementType": "labels.text.stroke", "stylers": [{ "color": "#242f3e" }] },
  { "featureType": "road", "elementType": "geometry", "stylers": [{ "color": "#38414e" }] },
  { "featureType": "road", "elementType": "geometry.stroke", "stylers": [{ "color": "#212a37" }] },
  { "featureType": "road", "elementType": "labels.text.fill", "stylers": [{ "color": "#9ca5b3" }] },
  { "featureType": "road.highway", "elementType": "geometry", "stylers": [{ "color": "#746855" }] },
  { "featureType": "road.highway", "elementType": "geometry.stroke", "stylers": [{ "color": "#1f2835" }] },
  { "featureType": "road.highway", "elementType": "labels.text.fill", "stylers": [{ "color": "#f3d19c" }] },
  { "featureType": "water", "elementType": "geometry", "stylers": [{ "color": "#17263c" }] },
  { "featureType": "water", "elementType": "labels.text.fill", "stylers": [{ "color": "#515c6d" }] },
  { "featureType": "water", "elementType": "labels.text.stroke", "stylers": [{ "color": "#17263c" }] }
]''';

class SeguimientoConductorMap extends StatefulWidget {
  final ServiciosRecord servicio;
  final double width;
  final double height;
  final Color originMarkerColor;
  final Color destinationMarkerColor;
  final double markerRadius;
  final Color driverIconColor;
  final Color routeColor;
  final String googleMapsApiKey;
  final String sessionToken;
  final Future<dynamic> Function()? onServiceDeleted;

  /// Modo oscuro
  final bool darkMode;

  const SeguimientoConductorMap({
    Key? key,
    required this.servicio,
    required this.width,
    required this.height,
    required this.googleMapsApiKey,
    required this.sessionToken,
    this.originMarkerColor = Colors.blue,
    this.destinationMarkerColor = Colors.red,
    this.markerRadius = 20.0,
    this.driverIconColor = Colors.orange,
    this.routeColor = Colors.blueAccent,
    this.onServiceDeleted,
    this.darkMode = false,
  }) : super(key: key);

  @override
  _SeguimientoConductorMapState createState() =>
      _SeguimientoConductorMapState();
}

class _SeguimientoConductorMapState extends State<SeguimientoConductorMap> {
  late gmaps.GoogleMapController _mapController;
  StreamSubscription<DocumentSnapshot>? _driverSub;
  StreamSubscription<DocumentSnapshot>? _serviceSub;
  gmaps.BitmapDescriptor? _driverDescriptor;
  gmaps.Marker? _fixedMarker;
  gmaps.Marker? _driverMarker;
  final Set<gmaps.Polyline> _polylines = {};
  String? _driverId;
  GeoPoint? _lastDriverPoint;
  String? _prevEstado;

  @override
  void initState() {
    super.initState();
    _prevEstado = widget.servicio.estado;
    _generateDriverDescriptor();
    _listenServiceChanges();
  }

  @override
  void didUpdateWidget(covariant SeguimientoConductorMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.darkMode != oldWidget.darkMode && _mapController != null) {
      _mapController.setMapStyle(widget.darkMode ? _darkMapStyle : null);
    }
  }

  @override
  void dispose() {
    _driverSub?.cancel();
    _serviceSub?.cancel();
    super.dispose();
  }

  void _listenServiceChanges() {
    _serviceSub = widget.servicio.reference.snapshots().listen((snapRaw) async {
      if (!snapRaw.exists) {
        _driverSub?.cancel();
        widget.onServiceDeleted?.call();
        return;
      }
      final data = snapRaw.data() as Map<String, dynamic>?;
      final newEstado = data?['estado'] as String? ?? '';
      if (newEstado != _prevEstado) {
        _prevEstado = newEstado;
        _fixedMarker = null;
        _driverMarker = null;
        _polylines.clear();
        _driverSub?.cancel();
        _initTracking(newEstado);
      }
    });
    _initTracking(_prevEstado!);
  }

  Future<void> _generateDriverDescriptor() async {
    final r = widget.markerRadius;
    final size = (r * 2).toInt();
    final rec = ui.PictureRecorder();
    final canvas = Canvas(rec);
    final c = Offset(r, r);
    canvas.drawShadow(
      Path()..addOval(Rect.fromCircle(center: c, radius: r)),
      Colors.black,
      4,
      false,
    );
    canvas.drawCircle(c, r, Paint()..color = Colors.white);
    const iconData = Icons.directions_car;
    final pStyle =
        ui.ParagraphStyle(textAlign: TextAlign.center, fontSize: r * 1.2);
    final tStyle = ui.TextStyle(
      color: widget.driverIconColor,
      fontFamily: iconData.fontFamily,
    );
    final b = ui.ParagraphBuilder(pStyle)
      ..pushStyle(tStyle)
      ..addText(String.fromCharCode(iconData.codePoint));
    final p = b.build()
      ..layout(ui.ParagraphConstraints(width: size.toDouble()));
    canvas.drawParagraph(p, Offset(0, r - r * 0.6));
    final pic = rec.endRecording();
    final img = await pic.toImage(size, size);
    final bd = await img.toByteData(format: ui.ImageByteFormat.png);
    if (bd != null) {
      _driverDescriptor =
          gmaps.BitmapDescriptor.fromBytes(bd.buffer.asUint8List());
      setState(() {});
    }
  }

  void _initTracking(String estado) {
    final info = widget.servicio.serviceInfo;
    if (info == null) return;

    final punto =
        (estado == 'Esperando conductor' || estado == 'El conductor llegó')
            ? LatLngFixed(
                info.coordenadasOrigen!.latitude,
                info.coordenadasOrigen!.longitude,
              )
            : LatLngFixed(
                info.coordenadasDestino!.latitude,
                info.coordenadasDestino!.longitude,
              );

    final marcadorColor =
        (estado == 'Esperando conductor' || estado == 'El conductor llegó')
            ? widget.originMarkerColor
            : widget.destinationMarkerColor;

    final ref = widget.servicio.idconductor;
    if (ref == null) return;
    _driverId = ref.id;

    _buildFixedMarkerIcon(marcadorColor).then((icon) {
      _fixedMarker = gmaps.Marker(
        markerId: const gmaps.MarkerId('fixed'),
        position: gmaps.LatLng(punto.lat, punto.lng),
        icon: icon,
      );
      setState(() {
        if (_driverMarker != null) _centerOnMarkers();
      });
    });

    final docRef =
        FirebaseFirestore.instance.collection('driverLocations').doc(_driverId);
    docRef.get().then((snapRaw) {
      final data = snapRaw.data() as Map<String, dynamic>?;
      final gp = data?['position']?['geopoint'] as GeoPoint?;
      if (gp != null) {
        _lastDriverPoint = gp;
        final dp = LatLngFixed(gp.latitude, gp.longitude);
        _driverMarker = gmaps.Marker(
          markerId: const gmaps.MarkerId('driver'),
          position: gmaps.LatLng(dp.lat, dp.lng),
          icon: _driverDescriptor ?? gmaps.BitmapDescriptor.defaultMarker,
        );
        setState(() {
          _updateRoute(dp, punto);
          if (_fixedMarker != null) _centerOnMarkers();
        });
      }
    });

    _driverSub = docRef.snapshots().listen((snapRaw) {
      final data = snapRaw.data() as Map<String, dynamic>?;
      final gp = data?['position']?['geopoint'] as GeoPoint?;
      if (gp == null) return;
      if (_lastDriverPoint != null &&
          _lastDriverPoint!.latitude == gp.latitude &&
          _lastDriverPoint!.longitude == gp.longitude) {
        return;
      }
      _lastDriverPoint = gp;
      final dp = LatLngFixed(gp.latitude, gp.longitude);
      _driverMarker = gmaps.Marker(
        markerId: const gmaps.MarkerId('driver'),
        position: gmaps.LatLng(dp.lat, dp.lng),
        icon: _driverDescriptor ?? gmaps.BitmapDescriptor.defaultMarker,
      );
      setState(() {
        _updateRoute(dp, punto);
        _centerOnMarkers();
      });
    });
  }

  Future<gmaps.BitmapDescriptor> _buildFixedMarkerIcon(Color color) async {
    final r = widget.markerRadius;
    final size = (r * 2).toInt();
    final rec = ui.PictureRecorder();
    final canvas = Canvas(rec);
    final c = Offset(r, r);
    canvas.drawShadow(Path()..addOval(Rect.fromCircle(center: c, radius: r)),
        Colors.black, 4, false);
    canvas.drawCircle(c, r, Paint()..color = color);
    canvas.drawCircle(c, r * 0.3, Paint()..color = Colors.white);
    final pic = rec.endRecording();
    final img = await pic.toImage(size, size);
    final bd = await img.toByteData(format: ui.ImageByteFormat.png);
    return gmaps.BitmapDescriptor.fromBytes(bd!.buffer.asUint8List());
  }

  Future<void> _updateRoute(LatLngFixed from, LatLngFixed to) async {
    final uri = Uri.parse(
      'https://maps.googleapis.com/maps/api/directions/json'
      '?origin=${from.lat},${from.lng}'
      '&destination=${to.lat},${to.lng}'
      '&key=${widget.googleMapsApiKey}'
      '&sessiontoken=${widget.sessionToken}',
    );
    try {
      final res = await http.get(uri);
      if (res.statusCode != 200) throw Exception();
      final data = json.decode(res.body) as Map<String, dynamic>;
      final routes = data['routes'] as List? ?? [];
      if (routes.isEmpty) throw Exception();

      final poly = routes[0]['overview_polyline']['points'] as String;
      final pts = PolylinePoints()
          .decodePolyline(poly)
          .map((p) => gmaps.LatLng(p.latitude, p.longitude))
          .toList();
      final pl = gmaps.Polyline(
        polylineId: const gmaps.PolylineId('route'),
        points: pts,
        color: widget.routeColor,
        width: 5,
      );
      _polylines
        ..removeWhere((p) => p.polylineId.value == 'route')
        ..add(pl);
      setState(() {});
      _mapController.animateCamera(
        gmaps.CameraUpdate.newLatLngBounds(_computeBounds(pts), 50),
      );
    } catch (_) {
      _centerOnMarkers();
    }
  }

  void _centerOnMarkers() {
    if (_fixedMarker == null || _driverMarker == null) return;
    final a = _fixedMarker!.position, b = _driverMarker!.position;
    final sw = gmaps.LatLng(
      math.min(a.latitude, b.latitude),
      math.min(a.longitude, b.longitude),
    );
    final ne = gmaps.LatLng(
      math.max(a.latitude, b.latitude),
      math.max(a.longitude, b.longitude),
    );
    _mapController.animateCamera(
      gmaps.CameraUpdate.newLatLngBounds(
        gmaps.LatLngBounds(southwest: sw, northeast: ne),
        50,
      ),
    );
  }

  gmaps.LatLngBounds _computeBounds(List<gmaps.LatLng> pts) {
    var minLat = pts.first.latitude, maxLat = pts.first.latitude;
    var minLng = pts.first.longitude, maxLng = pts.first.longitude;
    for (final p in pts) {
      minLat = math.min(minLat, p.latitude);
      maxLat = math.max(maxLat, p.latitude);
      minLng = math.min(minLng, p.longitude);
      maxLng = math.max(maxLng, p.longitude);
    }
    return gmaps.LatLngBounds(
      southwest: gmaps.LatLng(minLat, minLng),
      northeast: gmaps.LatLng(maxLat, maxLng),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: gmaps.GoogleMap(
        initialCameraPosition: gmaps.CameraPosition(
          target: _fixedMarker?.position ?? const gmaps.LatLng(0, 0),
          zoom: 14,
        ),
        markers: {
          if (_fixedMarker != null) _fixedMarker!,
          if (_driverMarker != null) _driverMarker!,
        },
        polylines: _polylines,
        onMapCreated: (c) {
          _mapController = c;
          // Aplica modo oscuro o claro
          _mapController.setMapStyle(
            widget.darkMode ? _darkMapStyle : null,
          );
          if (_fixedMarker != null && _driverMarker != null) {
            _centerOnMarkers();
          }
        },
        scrollGesturesEnabled: true,
        zoomGesturesEnabled: true,
        rotateGesturesEnabled: false,
        tiltGesturesEnabled: false,
      ),
    );
  }
}

/// Helper simple para lat/lng fijo
class LatLngFixed {
  final double lat, lng;
  LatLngFixed(this.lat, this.lng);
}
