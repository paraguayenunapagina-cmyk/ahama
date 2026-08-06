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

import '/flutter_flow/lat_lng.dart';
import '/custom_code/widgets/index.dart';
// End automatic imports

import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui'
    as ui; // Canvas, PictureRecorder, ImageByteFormat, TextDirection
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;

class MapaDobleRuta extends StatefulWidget {
  final double? width;
  final double? height;
  final String driverId;
  final LatLng origen;
  final LatLng destino;
  final String apiKey;
  final String sessionToken; // Nuevo parámetro
  final Color colorRuta1;
  final Color colorRuta2;

  /// Opcionales: ancho y alto fijos del recuadro de info
  final double? markerBoxWidth;
  final double? markerBoxHeight;

  /// Tamaño de fuente para duración/distancia
  final double markerFontSize;

  /// Factor de escala para todos los marcadores
  final double markerScale;

  /// Documento de servicio a vigilar
  final DocumentReference serviceDocRef;

  /// Callback al detectarse eliminación
  final VoidCallback? onServiceDeleted;

  /// Dark mode reactivo
  final bool darkMode;

  const MapaDobleRuta({
    Key? key,
    this.width,
    this.height,
    required this.driverId,
    required this.origen,
    required this.destino,
    required this.apiKey,
    required this.sessionToken, // requerido
    this.colorRuta1 = Colors.green,
    this.colorRuta2 = Colors.blue,
    this.markerBoxWidth,
    this.markerBoxHeight,
    this.markerFontSize = 12.0,
    this.markerScale = 1.0,
    required this.serviceDocRef,
    this.onServiceDeleted,
    this.darkMode = false,
  }) : super(key: key);

  @override
  _MapaDobleRutaState createState() => _MapaDobleRutaState();
}

class _MapaDobleRutaState extends State<MapaDobleRuta> {
  late gmaps.GoogleMapController _mapController;
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _driverSub;
  StreamSubscription<DocumentSnapshot>? _serviceSub;
  LatLng? _conductorPos;

  static const int _stroke1 = 5, _stroke2 = 5;
  gmaps.BitmapDescriptor? _iconA, _iconB, _iconDriver;
  final _polylines = <gmaps.PolylineId, gmaps.Polyline>{};
  final _markers = <gmaps.MarkerId, gmaps.Marker>{};

  String _dur1 = '', _dist1 = '';
  String _dur2 = '', _dist2 = '';

  // Para animar parcialmente la ruta conductor→origen
  List<gmaps.LatLng>? _route1Full;
  List<gmaps.LatLng> _route1Animated = [];
  Timer? _dynamicAnimationTimer;
  static const Duration _animStep = Duration(milliseconds: 16);

  // Estilo JSON para modo nocturno (mejorado con más detalles)
  static const String _darkMapStyle = '''
  [
    { "elementType": "geometry", "stylers": [{ "color": "#212121" }] },
    { "elementType": "labels.icon", "stylers": [{ "visibility": "off" }] },
    { "elementType": "labels.text.fill", "stylers": [{ "color": "#757575" }] },
    { "elementType": "labels.text.stroke", "stylers": [{ "color": "#212121" }] },
    { "featureType": "administrative", "elementType": "geometry", "stylers": [{ "color": "#757575" }] },
    { "featureType": "administrative.country", "elementType": "labels.text.fill", "stylers": [{ "color": "#9e9e9e" }] },
    { "featureType": "poi", "elementType": "geometry", "stylers": [{ "color": "#2c2c2c" }] },
    { "featureType": "poi", "elementType": "labels.text.fill", "stylers": [{ "color": "#757575" }] },
    { "featureType": "poi.park", "elementType": "geometry", "stylers": [{ "color": "#181818" }] },
    { "featureType": "poi.park", "elementType": "labels.text.fill", "stylers": [{ "color": "#616161" }] },
    { "featureType": "poi.park", "elementType": "labels.text.stroke", "stylers": [{ "color": "#1b1b1b" }] },
    { "featureType": "road", "elementType": "geometry.fill", "stylers": [{ "color": "#2c2c2c" }] },
    { "featureType": "road", "elementType": "geometry.stroke", "stylers": [{ "color": "#252525" }] },
    { "featureType": "road", "elementType": "labels.text.fill", "stylers": [{ "color": "#8a8a8a" }] },
    { "featureType": "road.arterial", "elementType": "geometry", "stylers": [{ "color": "#373737" }] },
    { "featureType": "road.highway", "elementType": "geometry", "stylers": [{ "color": "#3c3c3c" }] },
    { "featureType": "road.highway.controlled_access", "elementType": "geometry", "stylers": [{ "color": "#4e4e4e" }] },
    { "featureType": "transit", "elementType": "geometry", "stylers": [{ "color": "#2f2f2f" }] },
    { "featureType": "transit.station", "elementType": "labels.text.fill", "stylers": [{ "color": "#757575" }] },
    { "featureType": "water", "elementType": "geometry", "stylers": [{ "color": "#000000" }] },
    { "featureType": "water", "elementType": "labels.text.fill", "stylers": [{ "color": "#3d3d3d" }] }
  ]
  ''';

  @override
  void initState() {
    super.initState();
    _prepareIcons().then((_) {
      _driverSub = FirebaseFirestore.instance
          .collection('driverLocations')
          .doc(widget.driverId)
          .snapshots()
          .listen(_onDriverSnapshot);
      _serviceSub = widget.serviceDocRef.snapshots().listen((snap) {
        if (!snap.exists) widget.onServiceDeleted?.call();
      });
    });
  }

  @override
  void dispose() {
    _driverSub?.cancel();
    _serviceSub?.cancel();
    _dynamicAnimationTimer?.cancel();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant MapaDobleRuta old) {
    super.didUpdateWidget(old);
    if (old.darkMode != widget.darkMode) {
      _mapController.setMapStyle(widget.darkMode ? _darkMapStyle : null);
    }
  }

  Future<void> _prepareIcons() async {
    _iconA = await _createLabeledIcon(
      widget.colorRuta1,
      '',
      '',
      boxWidth: widget.markerBoxWidth,
      boxHeight: widget.markerBoxHeight,
      fontSize: widget.markerFontSize,
    );
    _iconB = await _createLabeledIcon(
      widget.colorRuta2,
      '',
      '',
      boxWidth: widget.markerBoxWidth,
      boxHeight: widget.markerBoxHeight,
      fontSize: widget.markerFontSize,
    );
    _iconDriver = await _createDriverIcon(widget.colorRuta1);
  }

  void _onDriverSnapshot(DocumentSnapshot<Map<String, dynamic>> snap) {
    if (!snap.exists) return;
    final gp = (snap.data()!['position'] as Map)['geopoint'] as GeoPoint;
    final nueva = LatLng(gp.latitude, gp.longitude);
    final isFirst = _conductorPos == null;
    final moved = _conductorPos != nueva;
    if (isFirst) {
      _conductorPos = nueva;
      if (!kIsWeb) {
        _loadRutas();
      } else {
        _updateMarkers();
        _fitToBounds();
      }
    } else if (moved) {
      _conductorPos = nueva;
      _updateMarkers();
      if (!kIsWeb) _updateDynamicRoute();
    }
  }

  Future<void> _loadRutas() async {
    if (_conductorPos == null) return;
    _polylines.clear();
    _dynamicAnimationTimer?.cancel();
    _route1Animated.clear();

    // Ruta conductor → origen
    await _trazarRuta(
      from: _conductorPos!,
      to: widget.origen,
      id: 'r1',
      color: widget.colorRuta1,
      width: _stroke1,
      onInfo: (d, di) {
        _dur1 = d;
        _dist1 = di;
      },
    );
    // Ruta origen → destino
    await _trazarRuta(
      from: widget.origen,
      to: widget.destino,
      id: 'r2',
      color: widget.colorRuta2,
      width: _stroke2,
      onInfo: (d, di) {
        _dur2 = d;
        _dist2 = di;
      },
    );

    // Guardar ruta completa para animación parcial
    _route1Full = _polylines[gmaps.PolylineId('r1')]?.points.toList();

    // Re-crear iconos con texto
    _iconA = await _createLabeledIcon(
      widget.colorRuta1,
      _dur1,
      _dist1,
      boxWidth: widget.markerBoxWidth,
      boxHeight: widget.markerBoxHeight,
      fontSize: widget.markerFontSize,
    );
    _iconB = await _createLabeledIcon(
      widget.colorRuta2,
      _dur2,
      _dist2,
      boxWidth: widget.markerBoxWidth,
      boxHeight: widget.markerBoxHeight,
      fontSize: widget.markerFontSize,
    );

    _updateMarkers();
    _fitToBounds();
  }

  Future<void> _updateDynamicRoute() async {
    if (_route1Full == null || _conductorPos == null) return;
    final current =
        gmaps.LatLng(_conductorPos!.latitude, _conductorPos!.longitude);
    int bestIdx = 0;
    double bestDist = double.infinity;
    for (int i = 0; i < _route1Full!.length; i++) {
      final d = _distanceMeters(current, _route1Full![i]);
      if (d < bestDist) {
        bestDist = d;
        bestIdx = i;
      }
    }
    if (bestDist > 50) {
      await _loadRutas();
      return;
    }
    final subPts = _route1Full!.sublist(bestIdx);
    _dynamicAnimationTimer?.cancel();
    _route1Animated.clear();
    int idx = 0;
    _dynamicAnimationTimer = Timer.periodic(_animStep, (t) {
      if (idx < subPts.length) {
        _route1Animated.add(subPts[idx++]);
        _polylines[gmaps.PolylineId('r1')] = gmaps.Polyline(
          polylineId: gmaps.PolylineId('r1'),
          color: widget.colorRuta1,
          width: _stroke1,
          points: List.of(_route1Animated),
        );
        setState(() {});
      } else {
        t.cancel();
      }
    });
  }

  double _distanceMeters(gmaps.LatLng a, gmaps.LatLng b) {
    const R = 6371000;
    final dLat = _rad(b.latitude - a.latitude);
    final dLon = _rad(b.longitude - a.longitude);
    final lat1 = _rad(a.latitude), lat2 = _rad(b.latitude);
    final h = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(lat1) *
            math.cos(lat2) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    return 2 * R * math.atan2(math.sqrt(h), math.sqrt(1 - h));
  }

  double _rad(double deg) => deg * math.pi / 180;

  Future<void> _trazarRuta({
    required LatLng from,
    required LatLng to,
    required String id,
    required Color color,
    required int width,
    required void Function(String, String) onInfo,
  }) async {
    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/directions/json'
      '?origin=${from.latitude},${from.longitude}'
      '&destination=${to.latitude},${to.longitude}'
      '&key=${widget.apiKey}'
      '&sessiontoken=${widget.sessionToken}',
    );
    final res = await http.get(url);
    if (res.statusCode != 200) return;
    final body = json.decode(res.body) as Map<String, dynamic>;
    final routes = body['routes'] as List<dynamic>;
    if (routes.isEmpty) return;
    final leg = routes[0]['legs'][0] as Map<String, dynamic>;
    onInfo(leg['duration']['text'], leg['distance']['text']);

    final pts =
        _decodePolyline(routes[0]['overview_polyline']['points'] as String);
    _polylines[gmaps.PolylineId(id)] = gmaps.Polyline(
      polylineId: gmaps.PolylineId(id),
      color: color,
      width: width,
      points: pts,
    );
    setState(() {});
  }

  List<gmaps.LatLng> _decodePolyline(String encoded) {
    final list = <gmaps.LatLng>[];
    int index = 0, lat = 0, lng = 0;
    while (index < encoded.length) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      lat += (result & 1) != 0 ? ~(result >> 1) : (result >> 1);

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      lng += (result & 1) != 0 ? ~(result >> 1) : (result >> 1);

      list.add(gmaps.LatLng(lat / 1e5, lng / 1e5));
    }
    return list;
  }

  Future<gmaps.BitmapDescriptor> _createLabeledIcon(
    Color color,
    String duration,
    String distance, {
    double? boxWidth,
    double? boxHeight,
    required double fontSize,
  }) async {
    final tp = TextPainter(
      text: TextSpan(
        text: '$duration\n$distance',
        style: TextStyle(
          color: Colors.white,
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          height: 1.2,
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: ui.TextDirection.ltr,
    )..layout();

    final scale = widget.markerScale;
    const padH0 = 8.0, padV0 = 4.0, circleR0 = 8.0, innerR0 = 4.0, gap0 = 4.0;
    final padH = padH0 * scale, padV = padV0 * scale;
    final circleR = circleR0 * scale,
        innerR = innerR0 * scale,
        gap = gap0 * scale;

    final measuredW = tp.width + padH * 2;
    final measuredH = tp.height + padV * 2;
    final boxW = boxWidth != null ? math.max(boxWidth, measuredW) : measuredW;
    final boxH = boxHeight != null ? math.max(boxHeight, measuredH) : measuredH;
    final totalH = boxH + gap + circleR * 2;

    final rec = ui.PictureRecorder();
    final canvas = Canvas(rec);
    final paintBg = Paint()..color = color;
    final paintW = Paint()..color = Colors.white;

    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, boxW, boxH),
      const Radius.circular(6),
    );
    canvas.drawRRect(rrect, paintBg);

    tp.paint(canvas, Offset((boxW - tp.width) / 2, (boxH - tp.height) / 2));

    final cy = boxH + gap + circleR;
    canvas.drawCircle(Offset(boxW / 2, cy), circleR, paintBg);
    canvas.drawCircle(Offset(boxW / 2, cy), innerR, paintW);

    final pic = rec.endRecording();
    final img = await pic.toImage(boxW.toInt(), totalH.toInt());
    final bytes = await img.toByteData(format: ui.ImageByteFormat.png);
    return gmaps.BitmapDescriptor.fromBytes(bytes!.buffer.asUint8List());
  }

  Future<gmaps.BitmapDescriptor> _createDriverIcon(Color color) async {
    final scale = widget.markerScale;
    final size = 50 * scale;
    final rec = ui.PictureRecorder();
    final canvas = Canvas(rec);
    final paintW = Paint()..color = Colors.white;

    canvas.drawCircle(Offset(size / 2, size / 2), size / 2, paintW);

    final tp = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(Icons.local_shipping.codePoint),
        style: TextStyle(
          fontSize: widget.markerFontSize * scale,
          fontFamily: Icons.local_shipping.fontFamily,
          color: color,
        ),
      ),
      textDirection: ui.TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset((size - tp.width) / 2, (size - tp.height) / 2));

    final pic = rec.endRecording();
    final img = await pic.toImage(size.toInt(), size.toInt());
    final bytes = await img.toByteData(format: ui.ImageByteFormat.png);
    return gmaps.BitmapDescriptor.fromBytes(bytes!.buffer.asUint8List());
  }

  void _updateMarkers() {
    _markers.clear();
    if (_iconA != null) {
      _markers[gmaps.MarkerId('A')] = gmaps.Marker(
        markerId: gmaps.MarkerId('A'),
        position: gmaps.LatLng(widget.origen.latitude, widget.origen.longitude),
        icon: _iconA!,
        anchor: const Offset(0.5, 1.0),
      );
    }
    if (_iconB != null) {
      _markers[gmaps.MarkerId('B')] = gmaps.Marker(
        markerId: gmaps.MarkerId('B'),
        position:
            gmaps.LatLng(widget.destino.latitude, widget.destino.longitude),
        icon: _iconB!,
        anchor: const Offset(0.5, 1.0),
      );
    }
    if (_iconDriver != null && _conductorPos != null) {
      _markers[gmaps.MarkerId('D')] = gmaps.Marker(
        markerId: gmaps.MarkerId('D'),
        position:
            gmaps.LatLng(_conductorPos!.latitude, _conductorPos!.longitude),
        icon: _iconDriver!,
        anchor: const Offset(0.5, 0.5),
      );
    }
    setState(() {});
  }

  void _fitToBounds() {
    final pts = <gmaps.LatLng>[];
    _polylines.values.forEach((p) => pts.addAll(p.points));
    if (pts.isEmpty) _markers.values.forEach((m) => pts.add(m.position));
    if (pts.isEmpty) return;
    double minLat = pts.first.latitude, maxLat = minLat;
    double minLng = pts.first.longitude, maxLng = minLng;
    for (var p in pts) {
      minLat = math.min(minLat, p.latitude);
      maxLat = math.max(maxLat, p.latitude);
      minLng = math.min(minLng, p.longitude);
      maxLng = math.max(maxLng, p.longitude);
    }
    final bounds = gmaps.LatLngBounds(
      southwest: gmaps.LatLng(minLat, minLng),
      northeast: gmaps.LatLng(maxLat, maxLng),
    );
    _mapController.animateCamera(
      gmaps.CameraUpdate.newLatLngBounds(bounds, 50),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_conductorPos == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: gmaps.GoogleMap(
        initialCameraPosition: gmaps.CameraPosition(
          target: kIsWeb
              ? gmaps.LatLng(
                  (widget.origen.latitude + widget.destino.latitude) / 2,
                  (widget.origen.longitude + widget.destino.longitude) / 2,
                )
              : gmaps.LatLng(_conductorPos!.latitude, _conductorPos!.longitude),
          zoom: 13,
        ),
        polylines: kIsWeb ? {} : Set<gmaps.Polyline>.of(_polylines.values),
        markers: Set<gmaps.Marker>.of(_markers.values),
        onMapCreated: (ctrl) {
          _mapController = ctrl;
          _fitToBounds();
          _mapController.setMapStyle(
            widget.darkMode ? _darkMapStyle : null,
          );
        },
        zoomControlsEnabled: false,
        rotateGesturesEnabled: false,
        tiltGesturesEnabled: false,
      ),
    );
  }
}
