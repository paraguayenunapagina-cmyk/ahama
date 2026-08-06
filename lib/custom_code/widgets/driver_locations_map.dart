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
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geolocator/geolocator.dart';

class DriverLocationsMap extends StatefulWidget {
  final double width;
  final double height;
  final String vehicleIconAsset;
  final bool darkMode;
  final Color buttonColor;
  final void Function(DocumentReference)? onViewProfile;
  final String language;

  const DriverLocationsMap({
    Key? key,
    this.width = double.infinity,
    this.height = 300,
    this.vehicleIconAsset = 'assets/images/Texto_del_párrafo_(32).png',
    this.darkMode = false,
    this.buttonColor = Colors.blue,
    this.onViewProfile,
    this.language = 'es',
  }) : super(key: key);

  @override
  _DriverLocationsMapState createState() => _DriverLocationsMapState();
}

class _DriverLocationsMapState extends State<DriverLocationsMap> {
  late gmaps.GoogleMapController _mapController;
  final Map<gmaps.MarkerId, gmaps.Marker> _markers = {};
  StreamSubscription<QuerySnapshot>? _subscription;

  String? _selectedDocId;
  Map<String, dynamic>? _selectedData;
  gmaps.LatLng? _selectedLatLng;
  bool _expanded = false;
  double _left = 0, _top = 0;

  static const _initialCam = gmaps.CameraPosition(
    target: gmaps.LatLng(4.5981, -74.0758),
    zoom: 12,
  );

  // Estilo nocturno completo
  static const _darkMapStyle = '''[
    {"elementType":"geometry","stylers":[{"color":"#242f3e"}]},
    {"elementType":"labels.text.fill","stylers":[{"color":"#746855"}]},
    {"elementType":"labels.text.stroke","stylers":[{"color":"#242f3e"}]},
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
  ]''';

  @override
  void initState() {
    super.initState();
    _listenDrivers();
  }

  @override
  void didUpdateWidget(covariant DriverLocationsMap old) {
    super.didUpdateWidget(old);
    if (widget.darkMode != old.darkMode) {
      _mapController.setMapStyle(widget.darkMode ? _darkMapStyle : null);
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  void _listenDrivers() {
    _subscription = FirebaseFirestore.instance
        .collection('driverLocations')
        .snapshots()
        .listen((snap) async {
      final newM = <gmaps.MarkerId, gmaps.Marker>{};
      for (var doc in snap.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final gp = (data['position'] as Map?)?['geopoint'] as GeoPoint?;
        if (gp == null) continue;
        final pos = gmaps.LatLng(gp.latitude, gp.longitude);
        final mid = gmaps.MarkerId(doc.id);
        // Usamos el timestamp de nivel superior
        final ts =
            (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now();
        final userRef =
            FirebaseFirestore.instance.collection('users').doc(doc.id);

        final info = {
          'nombre': data['nombre'] as String? ?? '',
          'categoria': data['categoria'] as String? ?? '',
          'fotoVehiculo': data['fotoVehiculo'] as String? ?? '',
          'updated': ts,
          'docRef': userRef,
        };

        final icon = await _createCustomMarkerBitmap(
          title: info['nombre'] as String,
          subtitle: info['categoria'] as String,
          assetPath: widget.vehicleIconAsset,
        );

        newM[mid] = gmaps.Marker(
          markerId: mid,
          position: pos,
          icon: icon,
          anchor: const Offset(0.5, 1),
          infoWindow: gmaps.InfoWindow.noText,
          onTap: () => _onDriverTap(doc.id, pos, info),
        );
      }

      setState(() {
        _markers
          ..clear()
          ..addAll(newM);
      });

      if (_selectedDocId != null) {
        final selMid = gmaps.MarkerId(_selectedDocId!);
        if (newM.containsKey(selMid)) {
          final newPos = newM[selMid]!.position;
          _mapController.animateCamera(
            gmaps.CameraUpdate.newLatLng(newPos),
          );
          _selectedLatLng = newPos;
          final sc = await _mapController.getScreenCoordinate(newPos);
          final dpr = MediaQuery.of(context).devicePixelRatio;
          setState(() {
            _left = sc.x / dpr;
            _top = sc.y / dpr;
          });
        }
      }
    });
  }

  Future<void> _onDriverTap(
    String docId,
    gmaps.LatLng pos,
    Map<String, dynamic> info,
  ) async {
    _selectedDocId = docId;
    _selectedLatLng = pos;
    _selectedData = info;
    _expanded = false;

    final sc = await _mapController.getScreenCoordinate(pos);
    final dpr = MediaQuery.of(context).devicePixelRatio;
    _left = sc.x / dpr;
    _top = sc.y / dpr;

    setState(() {});
    await Future.delayed(const Duration(milliseconds: 50));
    setState(() => _expanded = true);
  }

  void _reposition() {
    if (_selectedLatLng == null) return;
    _mapController.getScreenCoordinate(_selectedLatLng!).then((sc) {
      final dpr = MediaQuery.of(context).devicePixelRatio;
      setState(() {
        _left = sc.x / dpr;
        _top = sc.y / dpr;
      });
    });
  }

  void _onMapCreated(gmaps.GoogleMapController ctrl) async {
    _mapController = ctrl;
    _mapController.setMapStyle(widget.darkMode ? _darkMapStyle : null);
    _reposition();

    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied)
      perm = await Geolocator.requestPermission();
    if (perm == LocationPermission.always ||
        perm == LocationPermission.whileInUse) {
      final p = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      _mapController.animateCamera(
        gmaps.CameraUpdate.newCameraPosition(
          gmaps.CameraPosition(
              target: gmaps.LatLng(p.latitude, p.longitude), zoom: 14),
        ),
      );
    }
  }

  /// Crea el icono personalizado con burbuja y texto.
  Future<gmaps.BitmapDescriptor> _createCustomMarkerBitmap({
    required String title,
    required String subtitle,
    required String assetPath,
  }) async {
    const w = 160.0, h = 100.0, iconSize = 32.0, gap = 16.0;
    final boxH = h - iconSize - gap;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder, Rect.fromLTWH(0, 0, w, h));

    const bubbleColor = Color(0xFF2788F9);
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, w, boxH),
      const Radius.circular(8),
    );
    canvas.drawRRect(rrect, Paint()..color = bubbleColor);

    const lineW = 4.0, lineH = 8.0;
    final cx = w / 2;
    final lineRect = Rect.fromLTWH(cx - lineW / 2, boxH, lineW, lineH);
    canvas.drawRect(lineRect, Paint()..color = bubbleColor);

    void drawText(String txt, double y, double size, FontWeight fw) {
      final tp = TextPainter(
        text: TextSpan(
          text: txt,
          style: TextStyle(fontSize: size, fontWeight: fw, color: Colors.white),
        ),
        textAlign: TextAlign.center,
        textDirection: ui.TextDirection.ltr,
      );
      tp.layout(maxWidth: w - 16);
      tp.paint(canvas, Offset((w - tp.width) / 2, y));
    }

    drawText(title, 8, 16, FontWeight.bold);
    drawText(subtitle, 28, 14, FontWeight.w400);

    try {
      final dataImg = await rootBundle.load(assetPath);
      final codec = await ui.instantiateImageCodec(
        dataImg.buffer.asUint8List(),
        targetWidth: iconSize.toInt(),
        targetHeight: iconSize.toInt(),
      );
      final frame = await codec.getNextFrame();
      final cy = boxH + gap + iconSize / 2;
      canvas.drawCircle(
          Offset(cx, cy), iconSize / 2 + 4, Paint()..color = Colors.white);
      canvas.drawImage(
          frame.image, Offset(cx - iconSize / 2, cy - iconSize / 2), Paint());
    } catch (_) {}

    final pic = recorder.endRecording();
    final img = await pic.toImage(w.toInt(), h.toInt());
    final bytes = await img.toByteData(format: ui.ImageByteFormat.png);
    return gmaps.BitmapDescriptor.fromBytes(bytes!.buffer.asUint8List());
  }

  @override
  Widget build(BuildContext context) {
    const collapsedW = 140.0, collapsedH = 60.0;
    const expandedW = 200.0, expandedH = 180.0;
    const ptrSp = 4.0, ptrH = 8.0;

    final bgColor = widget.darkMode ? const Color(0xFF14181B) : Colors.white;
    final textColor = widget.darkMode ? Colors.white : Colors.black;

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        children: [
          gmaps.GoogleMap(
            initialCameraPosition: _initialCam,
            onMapCreated: _onMapCreated,
            markers: _markers.values.toSet(),
            onCameraMove: (_) {},
            onCameraIdle: _reposition,
            mapType: gmaps.MapType.normal,
            zoomControlsEnabled: true,
            myLocationEnabled: false,
          ),
          if (_selectedData != null)
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutBack,
              left: _left - (_expanded ? expandedW / 2 : collapsedW / 2),
              top: _top -
                  ((_expanded ? expandedH : collapsedH) +
                      (_expanded ? 0 : ptrSp + ptrH)) -
                  8,
              width: _expanded ? expandedW : collapsedW,
              height: _expanded ? expandedH : collapsedH,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutBack,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: _expanded
                        ? _buildExpandedContent(textColor)
                        : _buildCollapsedContent(textColor),
                  ),
                  if (!_expanded)
                    Positioned(
                      bottom: -ptrH,
                      left: (collapsedW / 2) - (ptrSp / 2),
                      child: SizedBox(width: ptrSp, height: ptrH),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCollapsedContent(Color textColor) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          _selectedData!['nombre'] as String,
          style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.bold, color: textColor),
        ),
        Text(
          _selectedData!['categoria'] as String,
          style: TextStyle(fontSize: 12, color: textColor),
        ),
      ],
    );
  }

  Widget _buildExpandedContent(Color textColor) {
    final labelUpdated =
        widget.language == 'en' ? 'Updated: ' : 'Actualizado: ';
    final buttonText = widget.language == 'en'
        ? 'View driver profile'
        : 'Ver perfil conductor';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.topRight,
          child: GestureDetector(
            onTap: () => setState(() => _selectedData = null),
            child: Icon(Icons.close, size: 20, color: textColor),
          ),
        ),
        Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundImage:
                  NetworkImage(_selectedData!['fotoVehiculo'] as String),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _selectedData!['nombre'] as String,
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: textColor),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _selectedData!['categoria'] as String,
                    style: TextStyle(
                        fontSize: 14, color: textColor.withOpacity(0.7)),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          '$labelUpdated' +
              (() {
                final dt = _selectedData!['updated'] as DateTime;
                return '${dt.day}/${dt.month}/${dt.year} '
                    '${dt.hour}:${dt.minute.toString().padLeft(2, '0')}';
              })(),
          style: TextStyle(fontSize: 12, color: textColor),
        ),
        const Spacer(),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: widget.buttonColor,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            elevation: 0,
            minimumSize: const Size.fromHeight(46),
          ),
          onPressed: () {
            final ref = _selectedData!['docRef'] as DocumentReference;
            widget.onViewProfile?.call(ref);
          },
          child: Text(buttonText),
        ),
      ],
    );
  }
}

/// Triángulo apuntando hacia abajo (no usado en colapsado ahora)
class _TrianglePainter extends CustomPainter {
  final Color color;
  _TrianglePainter({required this.color});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
