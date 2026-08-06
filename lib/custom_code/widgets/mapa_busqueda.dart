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

import '/custom_code/widgets/index.dart'; // Otros widgets personalizados
import '/custom_code/actions/index.dart'; // Otras acciones personalizadas
import '/flutter_flow/custom_functions.dart'; // Funciones custom

// Librerías de mapa y geolocación
import 'package:google_maps_flutter/google_maps_flutter.dart' as gm;
import '/flutter_flow/lat_lng.dart'; // LatLng de FlutterFlow
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

// Para dibujar el pin personalizado
import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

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

/// Widget “MapaBusqueda” personalizado para FlutterFlow
class MapaBusqueda extends StatefulWidget {
  /// Tamaño del mapa
  final double width;
  final double height;

  /// Color y zoom del pin
  final Color colorMarcador;
  final double zoom;
  final Color colorBoton;

  /// Tipo de búsqueda ('origen' o 'destino')
  final String tipoBusqueda;

  /// Lista de ZonasRecord (cada una con .reference.id y .coordenadas)
  final List<ZonasRecord> zonasDocs;

  /// Action Parameter: (posicion, direccion, zoneId, isInZone)
  final Future Function(
    LatLng posicion,
    String direccion,
    String? zoneId,
    bool? isInZone,
  )? detallesUbicacion;

  /// Color para dibujar los polígonos
  final Color polygonColor;

  /// Modo oscuro
  final bool darkMode;

  const MapaBusqueda({
    Key? key,
    required this.width,
    required this.height,
    required this.colorMarcador,
    required this.zoom,
    required this.colorBoton,
    required this.tipoBusqueda,
    required this.zonasDocs,
    this.detallesUbicacion,
    required this.polygonColor,
    this.darkMode = false,
  }) : super(key: key);

  @override
  _MapaBusquedaState createState() => _MapaBusquedaState();
}

class _MapaBusquedaState extends State<MapaBusqueda> {
  late gm.GoogleMapController _mapController;
  late gm.LatLng _currentCenter;
  String _direccion = 'Obteniendo dirección...';
  Uint8List? _pinBytes;
  bool _cargandoDireccion = false;
  Timer? _debounce;

  // Mapa de polígonos por zona
  final Map<String, List<gm.LatLng>> _zoneCoords = {};
  final Set<gm.Polygon> _zonePolygons = {};

  @override
  void initState() {
    super.initState();
    _setupZones();
    _determineInitialPosition();
    _generatePinBytes(widget.colorMarcador).then((b) {
      setState(() => _pinBytes = b);
    });
  }

  @override
  void didUpdateWidget(covariant MapaBusqueda oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.darkMode != oldWidget.darkMode && _mapController != null) {
      _mapController.setMapStyle(widget.darkMode ? _darkMapStyle : null);
    }
  }

  /// Carga polígonos desde zonasDocs y los dibuja
  void _setupZones() {
    for (final rec in widget.zonasDocs) {
      final id = rec.reference.id;
      final coords = (rec.coordenadas ?? [])
          .map((f) => gm.LatLng(f.latitude, f.longitude))
          .toList();
      _zoneCoords[id] = coords;
      _zonePolygons.add(
        gm.Polygon(
          polygonId: gm.PolygonId(id),
          points: coords,
          fillColor: widget.polygonColor.withOpacity(0.2),
          strokeColor: widget.polygonColor,
          strokeWidth: 2,
        ),
      );
    }
    setState(() {});
  }

  /// Obtiene posición inicial (GPS o AppState)
  void _determineInitialPosition() {
    final hasOr = FFAppState().direcciones.coordenadasOrigen != null;
    final hasDst = FFAppState().direcciones.coordenadasDestino != null;
    if ((widget.tipoBusqueda == 'origen' && !hasOr) ||
        (widget.tipoBusqueda == 'destino' && !hasDst)) {
      Geolocator.getCurrentPosition().then((pos) {
        _currentCenter = gm.LatLng(pos.latitude, pos.longitude);
        _updateAndNotify(_currentCenter);
      }).catchError((_) {
        _currentCenter = _getInitialCenter(widget.tipoBusqueda);
        _updateAndNotify(_currentCenter);
      });
    } else {
      _currentCenter = _getInitialCenter(widget.tipoBusqueda);
      _updateAndNotify(_currentCenter);
    }
  }

  /// Al mover el mapa: obtiene dirección, detecta zona y notifica
  Future<void> _updateAndNotify(gm.LatLng center) async {
    setState(() => _cargandoDireccion = true);
    final ffPoint = LatLng(center.latitude, center.longitude);

    // 1. Reverse geocoding
    String dir;
    try {
      final places =
          await placemarkFromCoordinates(center.latitude, center.longitude);
      dir = places.isNotEmpty
          ? '${places.first.street ?? ''}, ${places.first.locality ?? ''}'
          : 'Dirección no encontrada';
    } catch (_) {
      dir = 'Error al obtener dirección';
    }

    // 2. Detección de zona
    String? foundId;
    for (final e in _zoneCoords.entries) {
      final polyFF =
          e.value.map((g) => LatLng(g.latitude, g.longitude)).toList();
      if (_pointInPolygon(ffPoint, polyFF)) {
        foundId = e.key;
        break;
      }
    }
    final inside = foundId != null;

    // 3. Actualizar estado y lanzar callback
    setState(() {
      _direccion = dir;
      _cargandoDireccion = false;
    });
    if (widget.detallesUbicacion != null) {
      await widget.detallesUbicacion!(
        ffPoint,
        dir,
        foundId,
        inside,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        children: [
          gm.GoogleMap(
            onMapCreated: (c) {
              _mapController = c;
              // Aplica modo oscuro o claro en tiempo real
              _mapController.setMapStyle(
                widget.darkMode ? _darkMapStyle : null,
              );
            },
            initialCameraPosition:
                gm.CameraPosition(target: _currentCenter, zoom: widget.zoom),
            onCameraMove: (p) => _currentCenter = p.target,
            onCameraIdle: () => _updateAndNotify(_currentCenter),
            polygons: _zonePolygons,
            markers: const <gm.Marker>{},
          ),
          Center(
            child: Transform.translate(
              offset: const Offset(0, -24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_cargandoDireccion)
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                          color: widget.colorMarcador, shape: BoxShape.circle),
                      padding: const EdgeInsets.all(6),
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  else
                    Container(
                      constraints: const BoxConstraints(maxWidth: 140),
                      margin: const EdgeInsets.only(bottom: 6),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        color: widget.colorMarcador,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        _direccion,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  if (_pinBytes != null)
                    Image.memory(_pinBytes!)
                  else
                    const SizedBox.shrink(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Helpers: crear icono de pin
Future<Uint8List> _generatePinBytes(Color pinColor) async {
  const w = 38.0, h = 48.0;
  final rec = ui.PictureRecorder();
  final canvas = Canvas(rec);
  final outer = Paint()
    ..color = pinColor
    ..style = PaintingStyle.fill;
  final white = Paint()
    ..color = Colors.white
    ..style = PaintingStyle.fill;
  final center = Offset(w / 2, 19);
  canvas.drawCircle(center, 19, outer);
  canvas.drawCircle(center, 5, white);
  canvas.drawRect(Rect.fromLTWH(w / 2 - 1, 38, 2, 10), outer);
  final pic = rec.endRecording();
  final img = await pic.toImage(w.toInt(), h.toInt());
  final bd = await img.toByteData(format: ui.ImageByteFormat.png);
  return bd!.buffer.asUint8List();
}

// Posición inicial (AppState o fallback)
gm.LatLng _getInitialCenter(String tipoBusqueda) {
  final d = FFAppState().direcciones;
  if (d == null) return const gm.LatLng(19.432608, -99.133209);
  if (tipoBusqueda == 'origen' && d.coordenadasOrigen != null) {
    return gm.LatLng(
        d.coordenadasOrigen!.latitude, d.coordenadasOrigen!.longitude);
  }
  if (tipoBusqueda == 'destino' && d.coordenadasDestino != null) {
    return gm.LatLng(
        d.coordenadasDestino!.latitude, d.coordenadasDestino!.longitude);
  }
  return const gm.LatLng(19.432608, -99.133209);
}

// Ray-casting: punto en polígono
bool _pointInPolygon(LatLng pt, List<LatLng> poly) {
  final x = pt.longitude, y = pt.latitude;
  var inside = false;
  for (var i = 0, j = poly.length - 1; i < poly.length; j = i++) {
    final xi = poly[i].longitude, yi = poly[i].latitude;
    final xj = poly[j].longitude, yj = poly[j].latitude;
    final intersect =
        ((yi > y) != (yj > y)) && (x < (xj - xi) * (y - yi) / (yj - yi) + xi);
    if (intersect) inside = !inside;
  }
  return inside;
}
