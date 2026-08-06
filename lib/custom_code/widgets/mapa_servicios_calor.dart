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

import 'package:just_audio/just_audio.dart';
import 'package:flutter/widgets.dart';
import 'package:geoflutterfire2/geoflutterfire2.dart';
import 'package:intl/intl.dart';
import 'dart:async';
import 'dart:math' show sin, cos, asin, atan2, sqrt, pi;
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;
import 'package:cloud_firestore/cloud_firestore.dart';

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

class MapaServiciosCalor extends StatefulWidget {
  final String conductorId;
  final int radioKm;
  final double width;
  final double height;
  final Color hexColor;
  final double hexOpacity;
  final String currencyIso;
  final String notificationAudioUrl;
  final void Function(DocumentReference) referencia;
  final double saldo;
  final VoidCallback desconectar;
  final String languageCode;
  final bool darkMode;
  final bool paqueteria;
  final void Function(DocumentReference) servicio;
  final String estadoConductor;
  final String
      categoriaConductor; // Nuevo parámetro para la categoría del conductor

  const MapaServiciosCalor({
    Key? key,
    required this.conductorId,
    required this.radioKm,
    required this.width,
    required this.height,
    this.hexColor = Colors.red,
    this.hexOpacity = 0.3,
    required this.currencyIso,
    required this.notificationAudioUrl,
    required this.referencia,
    required this.saldo,
    required this.desconectar,
    this.languageCode = 'es',
    this.darkMode = false,
    this.paqueteria = true,
    required this.servicio,
    required this.estadoConductor,
    required this.categoriaConductor, // Nuevo parámetro requerido
  }) : super(key: key);

  @override
  _MapaServiciosCalorState createState() => _MapaServiciosCalorState();
}

class _MapaServiciosCalorState extends State<MapaServiciosCalor> {
  late final AudioPlayer _audioPlayer;
  late final StreamSubscription<DocumentSnapshot<Map<String, dynamic>>> _locSub;
  late final StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>
      _serviceSub;
  gmaps.GoogleMapController? _mapController;
  final _firestore = FirebaseFirestore.instance;
  final _geo = GeoFlutterFire();
  final _sheetController = DraggableScrollableController();
  int _prevCount = 0;
  gmaps.LatLng? _posicionConductor;
  DocumentReference? _prevServiceRef;

  static const _placeholderUrl =
      'https://firebasestorage.googleapis.com/v0/b/apphive-inc.appspot.com/o/usersmedia%2F8hcdJty348FERcN69uWsgq?alt=media&token=8b12104e-9dc8-456b-a5c1-6bc8c5235250';

  @override
  void initState() {
    super.initState();

    if (widget.estadoConductor == 'suspendido') {
      widget.desconectar();
    }

    _audioPlayer = AudioPlayer()..setUrl(widget.notificationAudioUrl);

    if (widget.saldo <= 0) widget.desconectar();

    _locSub = _firestore
        .collection('driverLocations')
        .doc(widget.conductorId)
        .snapshots()
        .listen((snap) {
      if (!snap.exists || snap.data() == null) return;
      final gp = snap.data()!['position']['geopoint'] as GeoPoint?;
      if (gp == null) return;

      final newPos = gmaps.LatLng(gp.latitude, gp.longitude);

      // Si es la primera vez que recibimos la ubicación, actualizamos el estado.
      // Si ya teníamos una, solo movemos la cámara.
      if (_posicionConductor == null) {
        setState(() => _posicionConductor = newPos);
      } else {
        setState(() => _posicionConductor = newPos);
        _mapController?.animateCamera(
          gmaps.CameraUpdate.newLatLng(newPos),
        );
      }
    });

    _serviceSub = _firestore
        .collection('users')
        .doc(widget.conductorId)
        .snapshots()
        .listen((snap) async {
      if (!snap.exists) return;
      final info = snap.data()!['infoConductor'] as Map<String, dynamic>? ?? {};
      final ref = info['idservicio'];
      if (ref is DocumentReference && ref != _prevServiceRef) {
        final servicioSnap =
            await _firestore.collection('servicios').doc(ref.id).get();
        if (servicioSnap.exists) {
          _prevServiceRef = ref;
          widget.servicio(ref);
        } else {
          await _firestore
              .collection('users')
              .doc(widget.conductorId)
              .update({'infoConductor.idservicio': FieldValue.delete()});
        }
      }
    });
  }

  @override
  void didUpdateWidget(covariant MapaServiciosCalor oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.estadoConductor == 'suspendido' &&
        oldWidget.estadoConductor != 'suspendido') {
      widget.desconectar();
    }

    if (widget.saldo <= 0 && oldWidget.saldo > 0) widget.desconectar();
    if (_mapController != null && widget.darkMode != oldWidget.darkMode) {
      _mapController!.setMapStyle(widget.darkMode ? _darkMapStyle : null);
    }
  }

  void _centerMap() {
    if (_mapController != null && _posicionConductor != null) {
      _mapController!.animateCamera(
        gmaps.CameraUpdate.newLatLng(_posicionConductor!),
      );
    }
  }

  gmaps.LatLng _computeOffset(gmaps.LatLng o, double dist, double brgDeg) {
    const R = 6378137.0;
    final lat1 = o.latitude * pi / 180;
    final lng1 = o.longitude * pi / 180;
    final brg = brgDeg * pi / 180;
    final dR = dist / R;
    final lat2 = asin(sin(lat1) * cos(dR) + cos(lat1) * sin(dR) * cos(brg));
    final lng2 = lng1 +
        atan2(sin(brg) * sin(dR) * cos(lat1), cos(dR) - sin(lat1) * sin(lat2));
    return gmaps.LatLng(lat2 * 180 / pi, lng2 * 180 / pi);
  }

  double _distanciaMetros(double lat1, double lng1, double lat2, double lng2) {
    const R = 6371000.0;
    final dLat = (lat2 - lat1) * pi / 180;
    final dLng = (lng2 - lng1) * pi / 180;
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(lat1 * pi / 180) *
            cos(lat2 * pi / 180) *
            sin(dLng / 2) *
            sin(dLng / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return R * c;
  }

  @override
  void dispose() {
    _locSub.cancel();
    _serviceSub.cancel();
    _audioPlayer.dispose();
    _sheetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // --- INICIO DE LA CORRECCIÓN ---
    // Si aún no hemos recibido la posición del conductor, mostramos un indicador de carga.
    if (_posicionConductor == null) {
      return Center(
        child: CircularProgressIndicator(
          color: widget.darkMode ? Colors.white : Colors.black,
        ),
      );
    }
    // --- FIN DE LA CORRECCIÓN ---

    if (widget.estadoConductor == 'suspendido') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.desconectar();
      });
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_mapController != null) {
        _mapController!.setMapStyle(widget.darkMode ? _darkMapStyle : null);
      }
    });

    // Ahora que sabemos que _posicionConductor no es nulo, podemos usarlo con seguridad.
    final opsStream = _geo
        .collection(
            collectionRef: _firestore.collection('serviceOpportunities'))
        .within(
          center: _geo.point(
            latitude: _posicionConductor!.latitude,
            longitude: _posicionConductor!.longitude,
          ),
          radius: widget.radioKm.toDouble(),
          field: 'position',
          strictMode: true,
        );

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: StreamBuilder<List<DocumentSnapshot>>(
        stream: opsStream,
        builder: (ctx, snap) {
          final ops = snap.data ?? [];
          final sorted = List<DocumentSnapshot>.from(ops)
            ..sort((a, b) {
              final aTs = (a.data() as Map<String, dynamic>? ?? {})['times']
                  ?['fecha_buscando_conductor'] as Timestamp?;
              final bTs = (b.data() as Map<String, dynamic>? ?? {})['times']
                  ?['fecha_buscando_conductor'] as Timestamp?;
              return (bTs?.toDate() ?? DateTime(0))
                  .compareTo((aTs?.toDate() ?? DateTime(0)));
            });

          final displayDocs = sorted.where((doc) {
            final data = doc.data() as Map<String, dynamic>? ?? {};
            final servicioInfo =
                data['servicio_info'] as Map<String, dynamic>? ?? {};
            final tipoServ =
                servicioInfo['tipoServicio'] as String? ?? 'express';

            if (tipoServ == 'paqueteria' && !widget.paqueteria) return false;

            if (tipoServ == 'express') {
              final categoriaServicio = servicioInfo['categoria'] as String?;
              if (categoriaServicio != null &&
                  categoriaServicio != widget.categoriaConductor) {
                return false;
              }
            }

            return true;
          }).toList();

          final hexPolygons = <gmaps.Polygon>{};
          for (var doc in displayDocs) {
            final posMap = (doc.data() as Map<String, dynamic>? ??
                {})['position'] as Map<String, dynamic>?;
            if (posMap?['geopoint'] is GeoPoint) {
              final gp = posMap!['geopoint'] as GeoPoint;
              final center = gmaps.LatLng(gp.latitude, gp.longitude);
              hexPolygons.add(
                gmaps.Polygon(
                  polygonId: gmaps.PolygonId(doc.id),
                  points: List.generate(
                      6, (i) => _computeOffset(center, 300, 360 / 6 * i)),
                  fillColor: widget.hexColor.withOpacity(widget.hexOpacity),
                  strokeColor: widget.hexColor.withOpacity(widget.hexOpacity),
                  strokeWidth: 1,
                ),
              );
            }
          }

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && _prevCount > 0 && displayDocs.length > _prevCount) {
              _sheetController.animateTo(
                0.6,
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOut,
              );
              _audioPlayer.seek(Duration.zero);
              _audioPlayer.play();
            }
            if (mounted) {
              _prevCount = displayDocs.length;
            }
          });

          final headerText = widget.languageCode == 'en'
              ? 'Available services'
              : 'Servicios disponibles';

          return Stack(
            children: [
              gmaps.GoogleMap(
                onMapCreated: (controller) {
                  _mapController = controller;
                  if (widget.darkMode) {
                    _mapController!.setMapStyle(_darkMapStyle);
                  }
                },
                initialCameraPosition: gmaps.CameraPosition(
                  target: _posicionConductor!, // Ahora es seguro usar '!'
                  zoom: 16,
                ),
                polygons: hexPolygons,
                markers: {},
                myLocationEnabled: true,
                myLocationButtonEnabled: true,
                zoomControlsEnabled: false,
              ),
              Positioned(
                bottom: 16,
                right: 16,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(16),
                    backgroundColor: widget.darkMode
                        ? const Color(0xFF1E1E1E)
                        : Colors.white,
                    foregroundColor:
                        widget.darkMode ? const Color(0xFFE0E0E0) : Colors.blue,
                  ),
                  onPressed: _centerMap,
                  child: Icon(
                    Icons.my_location,
                    color:
                        widget.darkMode ? const Color(0xFFE0E0E0) : Colors.blue,
                  ),
                ),
              ),
              if (displayDocs.isNotEmpty)
                DraggableScrollableSheet(
                  controller: _sheetController,
                  initialChildSize: 0.6,
                  minChildSize: 0.2,
                  maxChildSize: 0.85,
                  builder: (ctx, scrollCtrl) => ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(24)),
                    child: Material(
                      color: widget.darkMode
                          ? const Color(0xFF1E1E1E)
                          : Colors.white,
                      clipBehavior: Clip.antiAlias,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  headerText,
                                  style: TextStyle(
                                    color: widget.darkMode
                                        ? const Color(0xFFFFFFFF)
                                        : const Color(0xFF000000),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(
                                    Icons.close,
                                    color: widget.darkMode
                                        ? const Color(0xFFE0E0E0)
                                        : Colors.black,
                                  ),
                                  onPressed: () => _sheetController.animateTo(
                                    0.2,
                                    duration: const Duration(milliseconds: 400),
                                    curve: Curves.easeInOut,
                                  ),
                                ),
                              ],
                            ),
                            Divider(
                              color: widget.darkMode
                                  ? const Color(0xFF333333)
                                  : Colors.grey.shade300,
                              thickness: 0.3,
                            ),
                            Expanded(
                              child: ListView.builder(
                                controller: scrollCtrl,
                                itemCount: displayDocs.length,
                                itemBuilder: (ctx, i) {
                                  final docMap = displayDocs[i].data()
                                          as Map<String, dynamic>? ??
                                      {};
                                  final info = docMap['servicio_info']
                                          as Map<String, dynamic>? ??
                                      {};
                                  final tipoServ =
                                      info['tipoServicio'] as String? ??
                                          'express';
                                  final labelType = tipoServ == 'paqueteria'
                                      ? (widget.languageCode == 'en'
                                          ? 'Parcel'
                                          : 'Paquetería')
                                      : (widget.languageCode == 'en'
                                          ? 'Express'
                                          : 'Express');
                                  final rawMethod =
                                      info['metodo'] as String? ?? '';
                                  final labelMethod =
                                      rawMethod.toLowerCase().trim() ==
                                              'efectivo'
                                          ? (widget.languageCode == 'en'
                                              ? 'Cash'
                                              : 'Efectivo')
                                          : rawMethod;
                                  final first =
                                      info['nombreUsuario'] as String? ?? '';
                                  final last =
                                      info['apellidoUsuario'] as String? ?? '';
                                  final fullName = '$first $last'.trim();
                                  final displayName = fullName.isNotEmpty
                                      ? fullName
                                      : (widget.languageCode == 'en'
                                          ? 'No name'
                                          : 'Sin nombre');
                                  final photoUrl =
                                      info['fotoUsuario'] as String?;
                                  final displayPhoto =
                                      (photoUrl?.isNotEmpty == true)
                                          ? photoUrl!
                                          : _placeholderUrl;
                                  final price =
                                      (docMap['precio_base'] as num?) ?? 0;
                                  final priceStr = NumberFormat.currency(
                                    locale: widget.languageCode == 'en'
                                        ? 'en_US'
                                        : 'es',
                                    symbol: '${widget.currencyIso} ',
                                    decimalDigits: 0,
                                  ).format(price);
                                  String distLabel = '';
                                  final ori = info['coordenadasOrigen'];
                                  if (_posicionConductor != null &&
                                      ori is GeoPoint) {
                                    final dM = _distanciaMetros(
                                      _posicionConductor!.latitude,
                                      _posicionConductor!.longitude,
                                      ori.latitude,
                                      ori.longitude,
                                    );
                                    distLabel = dM < 1000
                                        ? '${dM.round()}m'
                                        : '${(dM / 1000).toStringAsFixed(1)}km';
                                  }
                                  return InkWell(
                                    onTap: () => widget
                                        .referencia(displayDocs[i].reference),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CircleAvatar(
                                            radius: 24,
                                            backgroundColor: widget.darkMode
                                                ? const Color(0xFF333333)
                                                : Colors.grey.shade200,
                                            backgroundImage:
                                                NetworkImage(displayPhoto),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Text(
                                                      displayName,
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        color: widget.darkMode
                                                            ? const Color(
                                                                0xFFFFFFFF)
                                                            : const Color(
                                                                0xFF000000),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 8),
                                                    Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 8,
                                                          vertical: 2),
                                                      decoration: BoxDecoration(
                                                        color: Colors.orange,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12),
                                                      ),
                                                      child: Text(
                                                        labelType,
                                                        style: const TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 10,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ),
                                                    const Spacer(),
                                                    Text(
                                                      distLabel,
                                                      style: TextStyle(
                                                        color: widget.darkMode
                                                            ? const Color(
                                                                0xFFB3B3B3)
                                                            : Colors.black,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 12,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 4),
                                                Row(
                                                  children: [
                                                    Text(
                                                      priceStr,
                                                      style: TextStyle(
                                                        color: widget.darkMode
                                                            ? const Color(
                                                                0xFFFFFFFF)
                                                            : Colors.black,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 16,
                                                      ),
                                                    ),
                                                    const SizedBox(width: 4),
                                                    Text(
                                                      '-',
                                                      style: TextStyle(
                                                        color: widget.darkMode
                                                            ? const Color(
                                                                0xFFB3B3B3)
                                                            : Colors.black,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                    ),
                                                    const SizedBox(width: 4),
                                                    Text(
                                                      labelMethod,
                                                      style: TextStyle(
                                                        color: widget.darkMode
                                                            ? const Color(
                                                                0xFFB3B3B3)
                                                            : Colors.black,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        fontSize: 16,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
// End custom widget code
