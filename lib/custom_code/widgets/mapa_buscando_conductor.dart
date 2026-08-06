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
import 'package:geoflutterfire2/geoflutterfire2.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';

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

class MapaBuscandoConductor extends StatefulWidget {
  final LatLng originLocation;
  final double width, height;
  final Color pinColor, radarColor, vehicleColor;
  final double zoom, pinCircleRadius, radarSizeFactor, driverPinRadius;
  final String categoria;
  final double radioKm;
  final ServiciosRecord servicio;
  final Color rejectButtonColor;
  final Color acceptButtonColor;
  final String currencySymbol;
  final bool sistemaOferta;
  final VoidCallback? callback;
  final void Function()? pasedTime;
  final Color badgeTextColor;
  final Color badgeBackgroundColor;
  final double badgeWidth;
  final double badgeHeight;
  final double badgeBorderRadius;
  final bool darkMode;
  final String languageCode;

  const MapaBuscandoConductor({
    Key? key,
    required this.originLocation,
    required this.width,
    required this.height,
    this.pinColor = Colors.blue,
    this.radarColor = Colors.blueAccent,
    this.vehicleColor = Colors.orange,
    this.zoom = 15.0,
    this.pinCircleRadius = 19.0,
    this.radarSizeFactor = 4.0,
    this.driverPinRadius = 16.0,
    required this.categoria,
    required this.radioKm,
    required this.servicio,
    this.rejectButtonColor = Colors.grey,
    this.acceptButtonColor = Colors.orange,
    this.currencySymbol = '\$',
    this.sistemaOferta = false,
    this.callback,
    this.pasedTime,
    this.badgeTextColor = Colors.white,
    this.badgeBackgroundColor = Colors.green,
    this.badgeWidth = 100.0,
    this.badgeHeight = 28.0,
    this.badgeBorderRadius = 14.0,
    this.darkMode = false,
    required this.languageCode,
  }) : super(key: key);

  @override
  _MapaBuscandoConductorState createState() => _MapaBuscandoConductorState();
}

class _MapaBuscandoConductorState extends State<MapaBuscandoConductor>
    with SingleTickerProviderStateMixin {
  late gmaps.GoogleMapController _mapController;
  late GeoFlutterFire _geo;
  Set<gmaps.Marker> _driverMarkers = {};
  gmaps.BitmapDescriptor? _driverDescriptor;
  late AnimationController _radarController;
  StreamSubscription<DocumentSnapshot>? _servSub;

  bool _sheetOpen = false;
  PersistentBottomSheetController? _bsController;
  void Function(VoidCallback)? _sheetSetState;
  final List<_Oferta> _pendientes = [];

  bool _hasAccepted = false;
  bool _hasFiredPassedTime = false;
  Timer? _passedTimer;

  @override
  void initState() {
    super.initState();
    _geo = GeoFlutterFire();
    _radarController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
    _generateDriverDescriptor();
    _startGeoStream();

    widget.servicio.reference.get().then((snap) {
      if (!mounted) return;
      final dataMap = snap.data() as Map<String, dynamic>?;

      if (!widget.sistemaOferta && (dataMap?['idconductor'] != null)) {
        widget.callback?.call();
      }

      final ofertasInitial =
          (dataMap?['contraofertas'] as List<dynamic>?) ?? [];
      _syncSheet(ofertasInitial);

      if (!_hasFiredPassedTime &&
          widget.pasedTime != null &&
          ofertasInitial.isEmpty) {
        final times = dataMap?['times'] as Map<String, dynamic>?;
        if (times?.containsKey('fecha_buscando_conductor') ?? false) {
          final raw = times!['fecha_buscando_conductor']!;
          DateTime fechaBuscando = (raw is Timestamp)
              ? raw.toDate()
              : (raw is DateTime
                  ? raw
                  : DateTime.tryParse(raw.toString()) ?? DateTime.now());
          final elapsed = DateTime.now().difference(fechaBuscando);
          final remaining = const Duration(minutes: 5) - elapsed;
          if (remaining <= Duration.zero) {
            _hasFiredPassedTime = true;
            widget.pasedTime!();
          } else {
            _passedTimer = Timer(remaining, () {
              if (!_hasAccepted &&
                  !_hasFiredPassedTime &&
                  _pendientes.isEmpty) {
                _hasFiredPassedTime = true;
                widget.pasedTime!();
              }
            });
          }
        }
      }
    });

    _servSub = widget.servicio.reference.snapshots().listen((snap) {
      if (!mounted) return;
      final dataMap = snap.data() as Map<String, dynamic>?;

      if (!widget.sistemaOferta && (dataMap?['idconductor'] != null)) {
        widget.callback?.call();
      }

      final ofertasLive = (dataMap?['contraofertas'] as List<dynamic>?) ?? [];
      _syncSheet(ofertasLive);

      if (!_hasFiredPassedTime &&
          !_hasAccepted &&
          widget.pasedTime != null &&
          ofertasLive.isEmpty) {
        final times = dataMap?['times'] as Map<String, dynamic>?;
        if (times?.containsKey('fecha_buscando_conductor') ?? false) {
          final raw = times!['fecha_buscando_conductor']!;
          DateTime fechaBuscando = (raw is Timestamp)
              ? raw.toDate()
              : (raw is DateTime
                  ? raw
                  : DateTime.tryParse(raw.toString()) ?? DateTime.now());
          if (DateTime.now().difference(fechaBuscando) >=
              const Duration(minutes: 5)) {
            _hasFiredPassedTime = true;
            _passedTimer?.cancel();
            widget.pasedTime!();
          }
        }
      }
    });
  }

  @override
  void dispose() {
    _radarController.dispose();
    _servSub?.cancel();
    _passedTimer?.cancel();
    super.dispose();
  }

  void _syncSheet(List<dynamic> ofertasRaw) {
    final now = DateTime.now();
    final nuevas = <_Oferta>[];

    for (var raw in ofertasRaw) {
      final m = Map<String, dynamic>.from(raw as Map);
      final fecha = DateTime.parse(m['fecha'] as String);
      final remain = const Duration(seconds: 15) - now.difference(fecha);

      if (remain.isNegative) {
        if (ofertasRaw.length <= 1) {
          widget.servicio.reference
              .update({'contraofertas': FieldValue.delete()});
        } else {
          widget.servicio.reference.update({
            'contraofertas': FieldValue.arrayRemove([raw])
          });
        }
      } else {
        nuevas.add(_Oferta(raw: m, remain: remain));
      }
    }

    if (!mounted) return;
    setState(() {
      _pendientes
        ..clear()
        ..addAll(nuevas);
    });

    if (_sheetOpen && _pendientes.isEmpty) {
      _bsController?.close();
    } else if (_sheetOpen) {
      _sheetSetState?.call(() {});
    } else if (_pendientes.isNotEmpty) {
      _openContraSheet();
    }
  }

  void _openContraSheet() {
    final isEnglish = widget.languageCode.toLowerCase().startsWith('en');
    final titleText = isEnglish ? 'Received Offers' : 'Ofertas recibidas';

    _sheetOpen = true;
    _bsController = Scaffold.of(context).showBottomSheet(
      (ctx) => StatefulBuilder(builder: (ctx2, setModalState) {
        _sheetSetState = setModalState;
        return Container(
          color: widget.darkMode ? const Color(0xCC000000) : Colors.black54,
          width: double.infinity,
          height: double.infinity,
          child: SafeArea(
            child: Column(children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: Column(
                  children: [
                    Text(
                      titleText,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (widget.darkMode)
                      const Divider(
                        color: Color(0xFF373737),
                        thickness: 2,
                      ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  itemCount: _pendientes.length,
                  separatorBuilder: (_, __) => widget.darkMode
                      ? const Divider(
                          color: Color(0xFF373737),
                          thickness: 1,
                          indent: 16,
                          endIndent: 16,
                        )
                      : const SizedBox(height: 12),
                  itemBuilder: (ctx, i) {
                    final oferta = _pendientes[i];
                    final id = (oferta.raw['id'] as DocumentReference).id;
                    return AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: _pendientes.contains(oferta)
                          ? _OfertaTile(
                              key: ValueKey(id),
                              oferta: oferta,
                              servicio: widget.servicio,
                              rejectButtonColor: widget.rejectButtonColor,
                              acceptButtonColor: widget.acceptButtonColor,
                              currencySymbol: widget.currencySymbol,
                              onRejected: () {
                                setModalState(() => _pendientes.remove(oferta));
                                widget.servicio.reference.update({
                                  'contraofertas':
                                      FieldValue.arrayRemove([oferta.raw])
                                });
                              },
                              onAccepted: () {
                                setModalState(() {
                                  _sheetOpen = false;
                                });
                                _bsController?.close();
                                setState(() => _hasAccepted = true);
                                widget.callback?.call();
                              },
                              badgeTextColor: widget.darkMode
                                  ? Colors.white
                                  : widget.badgeTextColor,
                              badgeBackgroundColor: widget.darkMode
                                  ? const Color(0xFF141414)
                                  : widget.badgeBackgroundColor,
                              badgeWidth: widget.badgeWidth,
                              badgeHeight: widget.badgeHeight,
                              badgeBorderRadius: widget.badgeBorderRadius,
                              languageCode: widget.languageCode,
                              darkMode: widget.darkMode,
                            )
                          : const SizedBox.shrink(),
                    );
                  },
                ),
              ),
            ]),
          ),
        );
      }),
      backgroundColor: Colors.transparent,
      elevation: 0,
    );
    _bsController!.closed.whenComplete(() {
      _sheetOpen = false;
      _sheetSetState = null;
      _bsController = null;
    });
  }

  Future<void> _generateDriverDescriptor() async {
    final r = widget.driverPinRadius;
    final size = (r * 2).toInt();
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final center = Offset(r, r);

    canvas.drawShadow(
      Path()..addOval(Rect.fromCircle(center: center, radius: r)),
      Colors.black,
      4,
      false,
    );
    canvas.drawCircle(center, r, Paint()..color = Colors.white);

    const iconData = Icons.directions_car;
    final pStyle = ui.ParagraphStyle(
      textAlign: TextAlign.center,
      fontSize: r * 1.2,
    );
    final tStyle = ui.TextStyle(
      color: widget.vehicleColor,
      fontFamily: iconData.fontFamily,
    );
    final builder = ui.ParagraphBuilder(pStyle)
      ..pushStyle(tStyle)
      ..addText(String.fromCharCode(iconData.codePoint));
    final paragraph = builder.build()
      ..layout(ui.ParagraphConstraints(width: size.toDouble()));
    canvas.drawParagraph(paragraph, Offset(0, r - r * 0.6));

    final pic = recorder.endRecording();
    final img = await pic.toImage(size, size);
    final bd = await img.toByteData(format: ui.ImageByteFormat.png);
    if (bd != null && mounted) {
      setState(() {
        _driverDescriptor =
            gmaps.BitmapDescriptor.fromBytes(bd.buffer.asUint8List());
      });
    }
  }

  void _startGeoStream() {
    final center = _geo.point(
      latitude: widget.originLocation.latitude,
      longitude: widget.originLocation.longitude,
    );
    final ref = FirebaseFirestore.instance.collection('driverLocations');
    _geo
        .collection(collectionRef: ref)
        .within(
          center: center,
          radius: widget.radioKm,
          field: 'position',
          strictMode: true,
        )
        .listen((drivers) {
      final markers = <gmaps.Marker>{};
      for (var d in drivers) {
        final data = d.data()! as Map<String, dynamic>;
        if (data['categoria'] == widget.categoria) {
          final gp = data['position']['geopoint'] as GeoPoint;
          markers.add(gmaps.Marker(
            markerId: gmaps.MarkerId(d.id),
            position: gmaps.LatLng(gp.latitude, gp.longitude),
            icon: _driverDescriptor ?? gmaps.BitmapDescriptor.defaultMarker,
          ));
        }
      }
      if (mounted) setState(() => _driverMarkers = markers);
    });
  }

  @override
  Widget build(BuildContext context) {
    final centerLL = gmaps.LatLng(
      widget.originLocation.latitude,
      widget.originLocation.longitude,
    );
    final radarSize = widget.pinCircleRadius * widget.radarSizeFactor;

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        alignment: Alignment.center,
        children: [
          gmaps.GoogleMap(
            initialCameraPosition:
                gmaps.CameraPosition(target: centerLL, zoom: widget.zoom),
            onMapCreated: (controller) {
              _mapController = controller;
              if (widget.darkMode) {
                _mapController.setMapStyle(_darkMapStyle);
              }
            },
            rotateGesturesEnabled: false,
            tiltGesturesEnabled: false,
            scrollGesturesEnabled: false,
            zoomGesturesEnabled: false,
            myLocationEnabled: false,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            markers: _driverMarkers,
          ),
          SizedBox(
            width: radarSize,
            height: radarSize,
            child: Stack(
              alignment: Alignment.center,
              children: [
                AnimatedBuilder(
                  animation: _radarController,
                  builder: (_, __) {
                    final t = _radarController.value;
                    return Container(
                      width: radarSize * t,
                      height: radarSize * t,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.radarColor.withOpacity(1 - t),
                      ),
                    );
                  },
                ),
                AnimatedBuilder(
                  animation: _radarController,
                  builder: (_, __) {
                    final t = (_radarController.value + 0.5) % 1.0;
                    return Container(
                      width: radarSize * t,
                      height: radarSize * t,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.radarColor.withOpacity(1 - t),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          CustomPaint(
            size: Size(
              widget.pinCircleRadius * 2,
              widget.pinCircleRadius * 2 + widget.pinCircleRadius * 0.5,
            ),
            painter: _OriginPinPainter(
              color: widget.pinColor,
              radius: widget.pinCircleRadius,
            ),
          ),
        ],
      ),
    );
  }
}

class _Oferta {
  final Map<String, dynamic> raw;
  final Duration remain;
  _Oferta({required this.raw, required this.remain});
}

class _OfertaTile extends StatefulWidget {
  final _Oferta oferta;
  final ServiciosRecord servicio;
  final Color rejectButtonColor;
  final Color acceptButtonColor;
  final String currencySymbol;
  final VoidCallback onRejected;
  final VoidCallback? onAccepted;
  final Color badgeTextColor;
  final Color badgeBackgroundColor;
  final double badgeWidth;
  final double badgeHeight;
  final double badgeBorderRadius;
  final String languageCode;
  final bool darkMode;

  const _OfertaTile({
    required Key key,
    required this.oferta,
    required this.servicio,
    required this.rejectButtonColor,
    required this.acceptButtonColor,
    required this.currencySymbol,
    required this.onRejected,
    this.onAccepted,
    this.badgeTextColor = Colors.white,
    this.badgeBackgroundColor = Colors.green,
    this.badgeWidth = 100.0,
    this.badgeHeight = 28.0,
    this.badgeBorderRadius = 14.0,
    required this.languageCode,
    this.darkMode = false,
  }) : super(key: key);

  @override
  __OfertaTileState createState() => __OfertaTileState();
}

class __OfertaTileState extends State<_OfertaTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Duration _remain;
  bool _isRejecting = false;
  bool _isAccepting = false;

  @override
  void initState() {
    super.initState();
    _remain = widget.oferta.remain;
    _ctrl = AnimationController(
      vsync: this,
      duration: _remain,
    )
      ..forward()
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          final pend = widget.servicio.contraofertas ?? [];
          if (pend.length <= 1) {
            widget.servicio.reference
                .update({'contraofertas': FieldValue.delete()});
          } else {
            widget.servicio.reference.update({
              'contraofertas': FieldValue.arrayRemove([widget.oferta.raw])
            });
          }
        }
      });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _handleReject() async {
    setState(() => _isRejecting = true);
    try {
      await widget.servicio.reference.update({
        'contraofertas': FieldValue.arrayRemove([widget.oferta.raw])
      });
      widget.onRejected();
    } finally {
      if (mounted) setState(() => _isRejecting = false);
    }
  }

  Future<void> _handleAccept() async {
    setState(() => _isAccepting = true);
    try {
      final driverRef = widget.oferta.raw['id'] as DocumentReference;
      final driverDoc = await driverRef.get();
      final driverData = driverDoc.data() as Map<String, dynamic>?;

      final isEnglish = widget.languageCode.toLowerCase().startsWith('en');
      final busyDriverMsg = isEnglish
          ? 'This driver is already taken'
          : 'Este conductor está ocupado';

      if (driverData?['infoConductor']?['idservicio'] != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(busyDriverMsg)),
        );
        await widget.servicio.reference.update({
          'contraofertas': FieldValue.arrayRemove([widget.oferta.raw])
        });
        widget.onRejected();
        return;
      }

      final serviceId = widget.servicio.reference.id;
      final oppRef = FirebaseFirestore.instance
          .collection('serviceOpportunities')
          .doc(serviceId);

      final ratingConductor = widget.oferta.raw['ratingConductor'];

      final serviceUpdate = {
        'data_conductor': {
          ...widget.oferta.raw['infoConductor'],
          if (ratingConductor != null) 'calificacion': ratingConductor,
        },
        'precio_base': widget.oferta.raw['valor'],
        'contraofertas': FieldValue.delete(),
        'estado': 'Esperando conductor',
        'times.fecha_aceptado': FieldValue.serverTimestamp(),
        'idconductor': widget.oferta.raw['id'],
      };

      final batch = FirebaseFirestore.instance.batch();
      batch.delete(oppRef);
      batch.update(widget.servicio.reference, serviceUpdate);
      batch.update(driverRef, {
        'infoConductor.idservicio': widget.servicio.reference,
      });

      widget.onAccepted?.call();
      widget.onRejected();

      await batch.commit();
    } catch (error) {
      final isEnglish = widget.languageCode.toLowerCase().startsWith('en');
      final errorMsg = isEnglish
          ? 'Error: ${error.toString()}'
          : 'Error: ${error.toString()}';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMsg)),
      );
    } finally {
      if (mounted) setState(() => _isAccepting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEnglish = widget.languageCode.toLowerCase().startsWith('en');
    final raw = widget.oferta.raw;
    final docRef = raw['id'] as DocumentReference;

    final rejectText = isEnglish ? 'Reject' : 'Rechazar';
    final acceptText = isEnglish ? 'Accept' : 'Aceptar';

    return FutureBuilder<DocumentSnapshot>(
      future: docRef.get(),
      builder: (ctx, snap) {
        if (!snap.hasData) return const SizedBox();
        final data = snap.data!.data()! as Map<String, dynamic>;

        final baseVal = (widget.servicio.precioBase?.toDouble() ?? 0);
        final offerVal = double.tryParse(raw['valor'].toString()) ?? 0;
        final showBadge = offerVal == baseVal;

        final nombre = (raw['nombre'] as String?) ??
            (data['nombre'] as String?) ??
            'Conductor';
        final fotoUrl = data['infoConductor']?['perfil'] as String?;
        final coche = data['infoConductor']?['marca'] as String? ?? '';
        final modelo = data['infoConductor']?['modelo'] as String? ?? '';

        final origLL = widget.servicio.serviceInfo!.coordenadasOrigen!;
        double lat2 = 0, lng2 = 0;
        final coord = raw['coordenadas'];
        if (coord is GeoPoint) {
          lat2 = coord.latitude;
          lng2 = coord.longitude;
        } else if (coord is Map) {
          lat2 = (coord['latitude'] as num).toDouble();
          lng2 = (coord['longitude'] as num).toDouble();
        }
        final distM = Geolocator.distanceBetween(
            origLL.latitude, origLL.longitude, lat2, lng2);
        final distKm = distM / 1000;
        final distStr = distM < 1000
            ? '${distM.toStringAsFixed(0)} m'
            : '${distKm.toStringAsFixed(1)} km';
        final rawTime = distKm / 40 * 60;
        final timeMin = rawTime.ceil() < 1 ? 1 : rawTime.ceil();
        final timeStr = '$timeMin min';

        final rawVal = double.tryParse(raw['valor'].toString()) ?? 0;
        final valorFmt = NumberFormat.currency(
          locale: 'es',
          symbol: widget.currencySymbol,
          decimalDigits: 0,
        ).format(rawVal);

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          decoration: BoxDecoration(
            color: widget.darkMode
                ? const Color(0xFF262626) // Contenedor sin opacidad
                : Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (showBadge)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: widget.badgeWidth,
                    height: widget.badgeHeight,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: widget.darkMode
                          ? const Color(0xFF141414)
                          : widget
                              .badgeBackgroundColor, // Usa el parámetro en light mode
                      borderRadius:
                          BorderRadius.circular(widget.badgeBorderRadius),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      isEnglish ? 'Your Fare' : 'Tu tarifa',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      softWrap: true,
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundImage:
                        fotoUrl != null ? NetworkImage(fotoUrl) : null,
                    backgroundColor: fotoUrl == null ? Colors.grey : null,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          nombre,
                          style: TextStyle(
                            fontSize: 14,
                            color:
                                widget.darkMode ? Colors.white : Colors.black,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          '$coche $modelo',
                          style: TextStyle(
                            fontSize: 14,
                            color:
                                widget.darkMode ? Colors.white : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        timeStr,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: widget.darkMode
                                ? const Color(0xFFCCCCCC)
                                : Colors.black),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        distStr,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: widget.darkMode
                                ? const Color(0xFFCCCCCC)
                                : Colors.black),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                valorFmt,
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: widget.darkMode ? Colors.white : Colors.black),
              ),
              if (widget.darkMode)
                const Divider(
                  color: Color(0xFF373737),
                  thickness: 1,
                ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: AnimatedBuilder(
                            animation: _ctrl,
                            builder: (context, child) {
                              return LinearProgressIndicator(
                                value: 1.0,
                                minHeight: 44,
                                backgroundColor: widget.darkMode
                                    ? Colors.red.withOpacity(
                                        0.1) // Rojo más transparente
                                    : const Color(
                                        0xFFF0F0F0), // Gris #F0F0F0 en light mode
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  widget.darkMode
                                      ? Colors.red.withOpacity(0.1)
                                      : const Color(0xFFF0F0F0),
                                ),
                              );
                            },
                          ),
                        ),
                        Positioned.fill(
                          child: Center(
                            child: _isRejecting
                                ? SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                          Colors.red),
                                    ),
                                  )
                                : Text(
                                    rejectText,
                                    style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 16,
                                        fontWeight:
                                            FontWeight.w600), // SemiBold
                                  ),
                          ),
                        ),
                        Positioned.fill(
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(20),
                              onTap: _isRejecting ? null : _handleReject,
                              splashColor: widget.darkMode
                                  ? Colors.red.withOpacity(0.2)
                                  : Colors.red.withOpacity(0.1),
                              highlightColor: widget.darkMode
                                  ? Colors.red.withOpacity(0.05)
                                  : Colors.red.withOpacity(0.05),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AnimatedBuilder(
                      animation: _ctrl,
                      builder: (ctx, child) {
                        final prog = 1.0 - _ctrl.value;
                        return Stack(
                          alignment: Alignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: LinearProgressIndicator(
                                value: prog,
                                minHeight: 44,
                                backgroundColor: widget.darkMode
                                    ? const Color(0xFF2F2F2F)
                                    : widget.acceptButtonColor.withOpacity(0.3),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  widget.darkMode
                                      ? const Color(
                                          0xFF4A4A4A) // Color más claro para el efecto
                                      : widget.acceptButtonColor,
                                ),
                              ),
                            ),
                            Positioned.fill(
                              child: Center(
                                child: _isAccepting
                                    ? SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.5,
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                  Colors.white),
                                        ),
                                      )
                                    : Text(
                                        acceptText,
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16),
                                      ),
                              ),
                            ),
                            Positioned.fill(
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(20),
                                  onTap: _isAccepting ? null : _handleAccept,
                                  splashColor: Colors.white.withOpacity(0.2),
                                  highlightColor: Colors.white.withOpacity(0.1),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _OriginPinPainter extends CustomPainter {
  final Color color;
  final double radius;
  _OriginPinPainter({required this.color, required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    final paintOuter = Paint()..color = color;
    final paintWhite = Paint()..color = Colors.white;
    final center = Offset(size.width / 2, radius);
    canvas.drawCircle(center, radius, paintOuter);
    canvas.drawCircle(center, radius * 0.26, paintWhite);
    final lineLeft = (size.width / 2) - (radius * 0.05);
    canvas.drawRect(
      Rect.fromLTWH(lineLeft, radius * 2, radius * 0.1, radius * 0.5),
      paintOuter,
    );
  }

  @override
  bool shouldRepaint(covariant _OriginPinPainter old) => false;
}
