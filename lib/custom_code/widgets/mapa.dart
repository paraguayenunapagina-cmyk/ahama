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
import 'dart:convert';
import 'dart:ui' as ui; // Para dibujar los íconos personalizados
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Mapa extends StatefulWidget {
  final LatLng initialLocation;
  final double width;
  final double height;
  final Color colorElementos;
  final double zoom;
  final bool darkMode; // Modo oscuro
  final void Function(bool)? onDraggingChanged;
  final DocumentReference userRef;
  final Future<dynamic> Function(DocumentReference)? onUnratedServiceFound;

  /// Callback para abrir el menú
  final Future<void> Function()? onMenuPressed;

  /// Código de idioma: "es" o "en"
  final String languageCode;

  const Mapa({
    Key? key,
    required this.initialLocation,
    required this.width,
    required this.height,
    required this.colorElementos,
    this.zoom = 14.0,
    this.darkMode = false,
    this.onDraggingChanged,
    required this.userRef,
    this.onUnratedServiceFound,
    this.onMenuPressed,
    this.languageCode = 'es',
  }) : super(key: key);

  @override
  State<Mapa> createState() => _MapaState();
}

class _MapaState extends State<Mapa> with SingleTickerProviderStateMixin {
  gmaps.GoogleMapController? _mapController;

  // Para ejecutar la action una sola vez
  bool _hasFiredUnrated = false;

  // GlobalKeys para medir posiciones en pantalla
  final GlobalKey _mapKey = GlobalKey();
  final GlobalKey _pinKey = GlobalKey();

  // Lat/Lng que Google Maps devuelve como “centro interno” (sin compensar)
  gmaps.LatLng _currentCenter = const gmaps.LatLng(6.48568, -75.39483);

  // Lat/Lng real del punto bajo la punta del pin (se calcula en onCameraIdle)
  gmaps.LatLng? _pinLatLng;

  /// Texto que se muestra bajo el pin (puede ser dirección, "Obteniendo...", error, etc.)
  late String _direccion;
  bool _cargandoDireccion = false;
  bool _primeraCarga = true; // Flag para evitar centrar en bucle
  String? _direccionDestino;
  gmaps.BitmapDescriptor? _originMarkerIcon;
  gmaps.BitmapDescriptor? _destinationMarkerIcon;
  LatLng? _lastCoordsO;
  LatLng? _lastCoordsD;

  // Debounce timer for reverse geocoding
  Timer? _debounceTimer;

  // Para manejar calificaciones pendientes
  DocumentReference? _unratedServiceRef;
  StreamSubscription<QuerySnapshot>? _ratingsSubscription;

  // Estilo JSON para modo oscuro
  static const String _darkMapStyle = '''[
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

  bool _ubicacionLista = false;
  bool _pushingProgrammaticCamera = false;
  bool _updatingFromReverse = false;

  @override
  void initState() {
    super.initState();
    _direccion = _getLoadingText();
    FFAppState().addListener(_onAppStateChange);
    _loadCustomMarkers();

    if (FFAppState().direcciones.coordenadasOrigen != null) {
      final o = FFAppState().direcciones.coordenadasOrigen!;
      _currentCenter = gmaps.LatLng(o.latitude, o.longitude);
      _lastCoordsO = o;
      _ubicacionLista = true;
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _pedirYGuardarUbicacionInicial();
      });
    }

    if (FFAppState().direcciones.coordenadasDestino != null) {
      _lastCoordsD = FFAppState().direcciones.coordenadasDestino!;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startRatingCheck();
    });
  }

  @override
  void didUpdateWidget(covariant Mapa oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_mapController != null && widget.darkMode != oldWidget.darkMode) {
      _mapController!.setMapStyle(widget.darkMode ? _darkMapStyle : null);
    }
  }

  Future<void> _startRatingCheck() async {
    final baseQuery = FirebaseFirestore.instance
        .collection('calificaciones')
        .where('data.idpasajero', isEqualTo: widget.userRef);

    // Primera verificación puntual
    try {
      final snap = await baseQuery.get();
      if (!_hasFiredUnrated) {
        for (final d in snap.docs) {
          final data = (d.data()['data'] as Map<String, dynamic>?) ?? {};
          if (!data.containsKey('ratingConductor')) {
            _hasFiredUnrated = true;
            widget.onUnratedServiceFound?.call(d.reference);
            _unratedServiceRef = d.reference;
            break;
          }
        }
      }
    } catch (_) {}

    // Listener solo dispara si aún no se ha ejecutado
    _ratingsSubscription = baseQuery.snapshots().listen((snapshot) {
      if (_hasFiredUnrated) return;
      for (final d in snapshot.docs) {
        final data = (d.data()['data'] as Map<String, dynamic>?) ?? {};
        if (!data.containsKey('ratingConductor')) {
          _hasFiredUnrated = true;
          widget.onUnratedServiceFound?.call(d.reference);
          _unratedServiceRef = d.reference;
          _ratingsSubscription?.cancel();
          break;
        }
      }
    });
  }

  Future<void> _pedirYGuardarUbicacionInicial() async {
    try {
      final pos = await Geolocator.getCurrentPosition();
      if (!mounted) return;
      final ll = gmaps.LatLng(pos.latitude, pos.longitude);

      setState(() => _currentCenter = ll);
      FFAppState().updateDireccionesStruct(
        (d) => d..coordenadasOrigen = LatLng(ll.latitude, ll.longitude),
      );
      _lastCoordsO = LatLng(ll.latitude, ll.longitude);
      _ubicacionLista = true;
      setState(() {});
      _obtenerDireccion(ll);
    } catch (_) {
      _ubicacionLista = true;
      setState(() {});
    }
  }

  String _getLoadingText() => widget.languageCode == 'en'
      ? 'Getting address...'
      : 'Obteniendo dirección...';
  String _getErrorText() => widget.languageCode == 'en'
      ? 'Error getting address'
      : 'Error obteniendo dirección';
  String _getNotFoundText() => widget.languageCode == 'en'
      ? 'Address not found'
      : 'Dirección no encontrada';

  void _onAppStateChange() {
    if (!mounted) return;
    final o = FFAppState().direcciones.coordenadasOrigen;
    final d = FFAppState().direcciones.coordenadasDestino;
    final aO = FFAppState().direcciones.direccionOrigen;
    final aD = FFAppState().direcciones.direccionDestino;

    if (o != null && o != _lastCoordsO && !_updatingFromReverse) {
      final ll = gmaps.LatLng(o.latitude, o.longitude);
      _pushingProgrammaticCamera = true;
      _mapController!.animateCamera(gmaps.CameraUpdate.newCameraPosition(
          gmaps.CameraPosition(target: ll, zoom: widget.zoom)));
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) setState(() => _pushingProgrammaticCamera = false);
      });

      setState(() {
        _currentCenter = ll;
        _lastCoordsO = o;
        if (aO?.trim().isNotEmpty ?? false) _direccion = aO!;
      });
      if (aO?.trim().isEmpty ?? true) {
        _obtenerDireccion(ll);
      }
    }

    if (d != null && d != _lastCoordsD) {
      final ll = gmaps.LatLng(d.latitude, d.longitude);
      try {
        final originLL = _lastCoordsO != null
            ? gmaps.LatLng(_lastCoordsO!.latitude, _lastCoordsO!.longitude)
            : ll;
        final latitudes = [originLL.latitude, ll.latitude];
        final longitudes = [originLL.longitude, ll.longitude];
        final sw = gmaps.LatLng(latitudes.reduce((a, b) => a < b ? a : b),
            longitudes.reduce((a, b) => a < b ? a : b));
        final ne = gmaps.LatLng(latitudes.reduce((a, b) => a > b ? a : b),
            longitudes.reduce((a, b) => a > b ? a : b));
        _mapController!.animateCamera(gmaps.CameraUpdate.newLatLngBounds(
            gmaps.LatLngBounds(southwest: sw, northeast: ne), 80));
      } catch (_) {}

      setState(() {
        _lastCoordsD = d;
        if (aD?.trim().isNotEmpty ?? false) _direccionDestino = aD!;
      });
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _ratingsSubscription?.cancel();
    FFAppState().removeListener(_onAppStateChange);
    super.dispose();
  }

  Future<void> _loadCustomMarkers() async {
    _originMarkerIcon = await _createOriginMarker();
    _destinationMarkerIcon = await _createDestinationMarker();
    if (mounted) setState(() {});
  }

  Future<gmaps.BitmapDescriptor> _createOriginMarker() async {
    const w = 38.0, h = 48.0;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final paintOuter = Paint()
      ..color = widget.colorElementos
      ..style = PaintingStyle.fill;
    final paintWhite = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w / 2, 19), 19, paintOuter);
    canvas.drawCircle(Offset(w / 2, 19), 5, paintWhite);
    canvas.drawRect(Rect.fromLTWH((w / 2) - 1, 38, 2, 10), paintOuter);
    final pic = recorder.endRecording();
    final img = await pic.toImage(w.toInt(), h.toInt());
    final bd = await img.toByteData(format: ui.ImageByteFormat.png);
    return gmaps.BitmapDescriptor.fromBytes(bd!.buffer.asUint8List());
  }

  Future<gmaps.BitmapDescriptor> _createDestinationMarker() async {
    const s = 38.0;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final paintOuter = Paint()
      ..color = Colors.orange
      ..style = PaintingStyle.fill;
    final paintWhite = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(s / 2, s / 2), s / 2, paintOuter);
    canvas.drawCircle(Offset(s / 2, s / 2), 5, paintWhite);
    final pic = recorder.endRecording();
    final img = await pic.toImage(s.toInt(), s.toInt());
    final bd = await img.toByteData(format: ui.ImageByteFormat.png);
    return gmaps.BitmapDescriptor.fromBytes(bd!.buffer.asUint8List());
  }

  Future<void> _obtenerDireccion(gmaps.LatLng coords,
      {bool isDestino = false}) async {
    if (isDestino || !mounted) return;

    setState(() {
      _cargandoDireccion = true;
      _direccion = _getLoadingText();
    });

    String dir = '';
    Placemark? place;
    try {
      if (kIsWeb) {
        final key = const String.fromEnvironment(
          'GOOGLE_MAPS_API_KEY',
          defaultValue: '',
        );
        final url = Uri.parse(
          'https://maps.googleapis.com/maps/api/geocode/json'
          '?latlng=${coords.latitude},${coords.longitude}&key=$key',
        );
        final resp = await http.get(url);
        final data = json.decode(resp.body);
        if (data['results'] != null && data['results'].isNotEmpty) {
          dir = data['results'][0]['formatted_address'] ?? '';
        }
      } else {
        final marks =
            await placemarkFromCoordinates(coords.latitude, coords.longitude);
        if (marks.isNotEmpty) {
          place = marks.first;
          dir = [
            place.street,
            place.subLocality,
            place.locality,
          ].where((e) => e?.trim().isNotEmpty ?? false).join(', ');
        }
      }
    } catch (_) {
      dir = _getErrorText();
    }

    bool looksLikePlusCode(String s) {
      return s.contains('+') && !s.contains(',');
    }

    if (looksLikePlusCode(dir)) {
      dir = place?.locality ??
          place?.administrativeArea ??
          place?.name ??
          _getNotFoundText();
    }

    if (!mounted) return;
    setState(() {
      _direccion = dir.isEmpty ? _getNotFoundText() : dir;
      _cargandoDireccion = false;
    });

    _updatingFromReverse = true;
    FFAppState().updateDireccionesStruct((d) => d
      ..coordenadasOrigen = LatLng(coords.latitude, coords.longitude)
      ..direccionOrigen = dir);
    FFAppState().notifyListeners();
    Future.delayed(const Duration(milliseconds: 50), () {
      _updatingFromReverse = false;
    });
  }

  List<gmaps.LatLng> _createArcPoints(gmaps.LatLng start, gmaps.LatLng end,
      {double arcIntensity = 0.15, int steps = 50}) {
    final lat1 = start.latitude, lng1 = start.longitude;
    final lat2 = end.latitude, lng2 = end.longitude;
    final midLat = (lat1 + lat2) / 2, midLng = (lng1 + lng2) / 2;
    final dLat = lat2 - lat1, dLng = lng2 - lng1;
    final perpLat = -dLng * arcIntensity, perpLng = dLat * arcIntensity;
    final ctrlLat = midLat + perpLat, ctrlLng = midLng + perpLng;
    final pts = <gmaps.LatLng>[];
    for (int i = 0; i <= steps; i++) {
      final t = i / steps, omt = 1 - t;
      final lat = omt * omt * lat1 + 2 * omt * t * ctrlLat + t * t * lat2;
      final lng = omt * omt * lng1 + 2 * omt * t * ctrlLng + t * t * lng2;
      pts.add(gmaps.LatLng(lat, lng));
    }
    return pts;
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_mapController != null) {
        _mapController!.setMapStyle(widget.darkMode ? _darkMapStyle : null);
      }
    });

    final o = FFAppState().direcciones.coordenadasOrigen;
    final d = FFAppState().direcciones.coordenadasDestino;
    final hasBoth = o != null && d != null;

    if (!_ubicacionLista && o == null) {
      return SizedBox(
        width: widget.width,
        height: widget.height,
        child: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    Set<gmaps.Marker> markers = {};
    Set<gmaps.Polyline> polylines = {};
    if (hasBoth) {
      final oIcon = _originMarkerIcon ??
          gmaps.BitmapDescriptor.defaultMarkerWithHue(
              gmaps.BitmapDescriptor.hueGreen);
      final dIcon = _destinationMarkerIcon ??
          gmaps.BitmapDescriptor.defaultMarkerWithHue(
              gmaps.BitmapDescriptor.hueRed);
      final oLL = gmaps.LatLng(o.latitude, o.longitude);
      final dLL = gmaps.LatLng(d.latitude, d.longitude);
      markers.add(gmaps.Marker(
          markerId: const gmaps.MarkerId('origin'),
          position: oLL,
          icon: oIcon));
      markers.add(gmaps.Marker(
          markerId: const gmaps.MarkerId('dest'), position: dLL, icon: dIcon));
      polylines.add(gmaps.Polyline(
          polylineId: const gmaps.PolylineId('route'),
          points: _createArcPoints(oLL, dLL),
          width: 4,
          color: widget.colorElementos));
    }

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Mapa principal
          Container(
            key: _mapKey,
            width: widget.width,
            height: widget.height,
            child: gmaps.GoogleMap(
              initialCameraPosition: gmaps.CameraPosition(
                  target: gmaps.LatLng(
                      _currentCenter.latitude, _currentCenter.longitude),
                  zoom: widget.zoom),
              markers: markers,
              polylines: polylines,
              rotateGesturesEnabled: false,
              tiltGesturesEnabled: false,
              myLocationEnabled: true,
              myLocationButtonEnabled: false, // Ocultar botón por defecto
              onMapCreated: (controller) {
                _mapController = controller;
                if (widget.darkMode) {
                  _mapController!.setMapStyle(_darkMapStyle);
                }
                if (_primeraCarga) {
                  if (_lastCoordsO != null && _lastCoordsD == null) {
                    final ll = gmaps.LatLng(
                        _lastCoordsO!.latitude, _lastCoordsO!.longitude);
                    _pushingProgrammaticCamera = true;
                    _mapController!.animateCamera(
                      gmaps.CameraUpdate.newCameraPosition(
                        gmaps.CameraPosition(target: ll, zoom: widget.zoom),
                      ),
                    );
                    Future.delayed(const Duration(milliseconds: 300), () {
                      if (mounted)
                        setState(() => _pushingProgrammaticCamera = false);
                    });
                  } else if (_lastCoordsO != null && _lastCoordsD != null) {
                    final latitudes = [
                      _lastCoordsO!.latitude,
                      _lastCoordsD!.latitude
                    ];
                    final longitudes = [
                      _lastCoordsO!.longitude,
                      _lastCoordsD!.longitude
                    ];
                    final sw = gmaps.LatLng(
                        latitudes.reduce((a, b) => a < b ? a : b),
                        longitudes.reduce((a, b) => a < b ? a : b));
                    final ne = gmaps.LatLng(
                        latitudes.reduce((a, b) => a > b ? a : b),
                        longitudes.reduce((a, b) => a > b ? a : b));
                    _mapController!.animateCamera(
                      gmaps.CameraUpdate.newLatLngBounds(
                        gmaps.LatLngBounds(southwest: sw, northeast: ne),
                        80,
                      ),
                    );
                  }
                  _primeraCarga = false;
                }
                widget.onDraggingChanged?.call(false);
              },
              onCameraMoveStarted: () {
                final o = FFAppState().direcciones.coordenadasOrigen;
                final d = FFAppState().direcciones.coordenadasDestino;
                if (!(o != null && d != null) &&
                    !_primeraCarga &&
                    !_pushingProgrammaticCamera) {
                  widget.onDraggingChanged?.call(true);
                }
                _debounceTimer?.cancel();
              },
              onCameraMove: (pos) {
                _currentCenter = pos.target;
              },
              onCameraIdle: () async {
                if (_pushingProgrammaticCamera) return;
                final o = FFAppState().direcciones.coordenadasOrigen;
                final d = FFAppState().direcciones.coordenadasDestino;
                if (o != null && d != null) {
                  widget.onDraggingChanged?.call(false);
                  return;
                }
                if (_mapController == null) return;
                final latLngUnderPin = _currentCenter;
                setState(() {
                  _pinLatLng = latLngUnderPin;
                });
                _debounceTimer?.cancel();
                _debounceTimer = Timer(const Duration(milliseconds: 300), () {
                  _obtenerDireccion(latLngUnderPin);
                  widget.onDraggingChanged?.call(false);
                });
              },
            ),
          ),

          // Botón de menú (top-left), un poco más abajo y más grande
          Positioned(
            top: 20,
            left: 12,
            child: Material(
              color: widget.darkMode ? const Color(0xFF262626) : Colors.white,
              shape: const CircleBorder(),
              elevation: 2,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () {
                  widget.onMenuPressed?.call();
                },
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Icon(
                    Icons.menu,
                    color: widget.darkMode ? Colors.white : Colors.grey,
                    size: 28,
                  ),
                ),
              ),
            ),
          ),

          // Botón de recenter personalizado (top-right), un poco más abajo y más grande
          Positioned(
            top: 20,
            right: 12,
            child: Material(
              color: widget.darkMode ? const Color(0xFF262626) : Colors.white,
              shape: const CircleBorder(),
              elevation: 2,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () async {
                  try {
                    final pos = await Geolocator.getCurrentPosition();
                    if (_mapController != null) {
                      final ll = gmaps.LatLng(pos.latitude, pos.longitude);
                      _mapController!
                          .animateCamera(gmaps.CameraUpdate.newLatLng(ll));
                    }
                  } catch (_) {}
                },
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Icon(
                    Icons.my_location,
                    color: widget.darkMode ? Colors.white : Colors.grey,
                    size: 28,
                  ),
                ),
              ),
            ),
          ),

          // Indicador de pin y dirección
          if (!(o != null && d != null))
            Align(
              alignment: const Alignment(0, -0.1),
              child: Column(
                key: _pinKey,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_cargandoDireccion)
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                          color: widget.colorElementos, shape: BoxShape.circle),
                      padding: const EdgeInsets.all(6),
                      child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white)),
                    )
                  else
                    Container(
                      constraints: const BoxConstraints(maxWidth: 140),
                      margin: const EdgeInsets.only(bottom: 6),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                          color: widget.colorElementos,
                          borderRadius: BorderRadius.circular(6)),
                      child: Text(
                        _direccion,
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  Column(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                            color: widget.colorElementos,
                            shape: BoxShape.circle),
                        child: Center(
                          child: Container(
                              width: 10,
                              height: 10,
                              decoration: const BoxDecoration(
                                  color: Colors.white, shape: BoxShape.circle)),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Container(
                          width: 2, height: 10, color: widget.colorElementos),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// End custom widget code
