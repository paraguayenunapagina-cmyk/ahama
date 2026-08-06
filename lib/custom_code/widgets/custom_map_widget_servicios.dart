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

import '/flutter_flow/custom_functions.dart';

import 'dart:async';
import 'dart:ui' as ui; // Para dibujar iconos
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;
import 'package:cloud_firestore/cloud_firestore.dart';

class CustomMapWidgetServicios extends StatefulWidget {
  final LatLng coordenadasOrigen;
  final LatLng coordenadasDestino;
  final double width;
  final double height;
  final Color lineColor;
  final Color originColor;
  final Color destinationColor;
  final DocumentReference? pedidoRef;
  final void Function(DocumentReference?)? ref;
  final bool isDarkMode; // Parámetro obligatorio
  final Future<dynamic> Function()?
      empty; // NUEVO: acción que se dispara al eliminar documento

  const CustomMapWidgetServicios({
    Key? key,
    required this.coordenadasOrigen,
    required this.coordenadasDestino,
    required this.width,
    required this.height,
    required this.lineColor,
    required this.originColor,
    required this.destinationColor,
    this.pedidoRef,
    this.ref,
    required this.isDarkMode,
    this.empty, // NUEVO parámetro
  }) : super(key: key);

  @override
  _CustomMapWidgetServiciosState createState() =>
      _CustomMapWidgetServiciosState();
}

class _CustomMapWidgetServiciosState extends State<CustomMapWidgetServicios> {
  static const int _markerSize = 30;
  gmaps.BitmapDescriptor? _originIcon;
  gmaps.BitmapDescriptor? _destIcon;
  StreamSubscription<DocumentSnapshot>? _servSub;
  List<gmaps.LatLng>? _routePointsFull;
  List<gmaps.LatLng> _routePointsAnimated = [];
  Timer? _routeAnimationTimer;
  static const Duration _animStep = Duration(milliseconds: 16);

  // Estilo JSON para modo nocturno
  static const String _darkMapStyle = '''
  [
    {"elementType":"geometry","stylers":[{"color":"#242f3e"}]},
    {"elementType":"labels.text.stroke","stylers":[{"color":"#242f3e"}]},
    {"elementType":"labels.text.fill","stylers":[{"color":"#746855"}]},
    {"featureType":"administrative.locality","elementType":"labels.text.fill","stylers":[{"color":"#d59563"}]},
    {"featureType":"poi","elementType":"labels.text.fill","stylers":[{"color":"#d59563"}]},
    {"featureType":"poi.park","elementType":"geometry","stylers":[{"color":"#263c3f"}]},
    {"featureType":"poi.park","elementType":"labels.text.fill","stylers":[{"color":"#6b9a76"}]},
    {"featureType":"road","elementType":"geometry","stylers":[{"color":"#38414e"}]},
    {"featureType":"road","elementType":"geometry.stroke","stylers":[{"color":"#212a37"}]},
    {"featureType":"road","elementType":"labels.text.fill","stylers":[{"color":"#9ca5b3"}]},
    {"featureType":"road.highway","elementType":"geometry","stylers":[{"color":"#746855"}]},
    {"featureType":"road.highway","elementType":"geometry.stroke","stylers":[{"color":"#1f2835"}]},
    {"featureType":"road.highway","elementType":"labels.text.fill","stylers":[{"color":"#f3d19c"}]},
    {"featureType":"transit","elementType":"geometry","stylers":[{"color":"#2f3948"}]},
    {"featureType":"transit.station","elementType":"labels.text.fill","stylers":[{"color":"#d59563"}]},
    {"featureType":"water","elementType":"geometry","stylers":[{"color":"#17263c"}]},
    {"featureType":"water","elementType":"labels.text.fill","stylers":[{"color":"#515c6d"}]},
    {"featureType":"water","elementType":"labels.text.stroke","stylers":[{"color":"#17263c"}]}
  ]
  ''';

  late gmaps.GoogleMapController _mapController;

  @override
  void initState() {
    super.initState();
    _createMarker(widget.originColor).then((icon) {
      if (mounted) setState(() => _originIcon = icon);
    });
    _createMarker(widget.destinationColor).then((icon) {
      if (mounted) setState(() => _destIcon = icon);
    });

    if (widget.pedidoRef != null) {
      _servSub = widget.pedidoRef!.snapshots().listen((snap) {
        if (!snap.exists) {
          // SOLO aquí: documento eliminado
          widget.empty?.call();
          return;
        }
        DocumentReference? conductorRef;
        try {
          conductorRef = snap.get('idconductor') as DocumentReference?;
        } catch (_) {
          conductorRef = null;
        }
        widget.ref?.call(conductorRef);
      });
    }
  }

  @override
  void dispose() {
    _servSub?.cancel();
    _routeAnimationTimer?.cancel();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant CustomMapWidgetServicios old) {
    super.didUpdateWidget(old);
    // Refleja el cambio de modo oscuro/ligth en tiempo real
    if (old.isDarkMode != widget.isDarkMode) {
      _mapController.setMapStyle(
        widget.isDarkMode ? _darkMapStyle : null,
      );
    }
  }

  Future<gmaps.BitmapDescriptor> _createMarker(Color color) async {
    final double size = _markerSize.toDouble();
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final paintOuter = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final paintWhite = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final center = Offset(size / 2, size / 2);
    canvas.drawCircle(center, size / 2, paintOuter);
    canvas.drawCircle(center, size / 5, paintWhite);

    final picture = recorder.endRecording();
    final img = await picture.toImage(size.toInt(), size.toInt());
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    return gmaps.BitmapDescriptor.fromBytes(data!.buffer.asUint8List());
  }

  @override
  Widget build(BuildContext context) {
    final origen = gmaps.LatLng(
      widget.coordenadasOrigen.latitude,
      widget.coordenadasOrigen.longitude,
    );
    final destino = gmaps.LatLng(
      widget.coordenadasDestino.latitude,
      widget.coordenadasDestino.longitude,
    );

    final originIcon = _originIcon ??
        gmaps.BitmapDescriptor.defaultMarkerWithHue(
          gmaps.BitmapDescriptor.hueAzure,
        );
    final destIcon = _destIcon ??
        gmaps.BitmapDescriptor.defaultMarkerWithHue(
          gmaps.BitmapDescriptor.hueOrange,
        );

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: gmaps.GoogleMap(
        initialCameraPosition: gmaps.CameraPosition(target: origen, zoom: 12),
        markers: {
          gmaps.Marker(
            markerId: const gmaps.MarkerId('origen'),
            position: origen,
            icon: originIcon,
            anchor: const Offset(0.5, 0.5),
          ),
          gmaps.Marker(
            markerId: const gmaps.MarkerId('destino'),
            position: destino,
            icon: destIcon,
            anchor: const Offset(0.5, 0.5),
          ),
        },
        polylines: {
          gmaps.Polyline(
            polylineId: const gmaps.PolylineId('ruta'),
            points: _routePointsAnimated.isNotEmpty
                ? _routePointsAnimated
                : _createArc(origen, destino, arcIntensity: 0.15),
            color: widget.lineColor,
            width: 4,
          ),
        },
        onMapCreated: (controller) async {
          _mapController = controller;
          final full = _createArc(origen, destino, arcIntensity: 0.15);
          final bounds = _boundsFromPoints(full);
          await controller.animateCamera(
            gmaps.CameraUpdate.newLatLngBounds(bounds, 50),
          );
          controller.setMapStyle(
            widget.isDarkMode ? _darkMapStyle : null,
          );

          _routeAnimationTimer?.cancel();
          _routePointsFull = full;
          _routePointsAnimated.clear();
          int idx = 0;
          _routeAnimationTimer = Timer.periodic(_animStep, (t) {
            if (idx < _routePointsFull!.length) {
              _routePointsAnimated.add(_routePointsFull![idx++]);
              setState(() {});
            } else {
              t.cancel();
            }
          });
        },
        rotateGesturesEnabled: false,
        tiltGesturesEnabled: false,
        myLocationEnabled: false,
        myLocationButtonEnabled: false,
      ),
    );
  }

  List<gmaps.LatLng> _createArc(
    gmaps.LatLng a,
    gmaps.LatLng b, {
    double arcIntensity = .15,
    int steps = 50,
  }) {
    final lat1 = a.latitude, lng1 = a.longitude;
    final lat2 = b.latitude, lng2 = b.longitude;
    final midLat = (lat1 + lat2) / 2, midLng = (lng1 + lng2) / 2;
    final dx = lat2 - lat1, dy = lng2 - lng1;
    final perpLat = -dy * arcIntensity, perpLng = dx * arcIntensity;
    final ctrlLat = midLat + perpLat, ctrlLng = midLng + perpLng;

    return List.generate(steps + 1, (i) {
      final t = i / steps, omt = 1 - t;
      final lat = omt * omt * lat1 + 2 * omt * t * ctrlLat + t * t * lat2;
      final lng = omt * omt * lng1 + 2 * omt * t * ctrlLng + t * t * lng2;
      return gmaps.LatLng(lat, lng);
    });
  }

  gmaps.LatLngBounds _boundsFromPoints(List<gmaps.LatLng> points) {
    double? minLat, maxLat, minLng, maxLng;
    for (var p in points) {
      minLat = minLat == null ? p.latitude : min(minLat, p.latitude);
      maxLat = maxLat == null ? p.latitude : max(maxLat, p.latitude);
      minLng = minLng == null ? p.longitude : min(minLng, p.longitude);
      maxLng = maxLng == null ? p.longitude : max(maxLng, p.longitude);
    }
    return gmaps.LatLngBounds(
      southwest: gmaps.LatLng(minLat ?? 0, minLng ?? 0),
      northeast: gmaps.LatLng(maxLat ?? 0, maxLng ?? 0),
    );
  }
}
