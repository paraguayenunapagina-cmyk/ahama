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

import 'dart:math' as math;
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;
import '/flutter_flow/lat_lng.dart';

typedef OnZonaSaved = void Function();

// Cache persistente a nivel de aplicación
final _zonaCache = <String, Map<String, dynamic>>{};

class ZonaCreatorWidget extends StatefulWidget {
  final double? width, height, buttonHeight, buttonRadius;
  final Color? buttonColor;
  final String? zoneId;
  final bool paqueteriaHabilitada;
  final OnZonaSaved? onSaved;

  const ZonaCreatorWidget({
    Key? key,
    this.width,
    this.height,
    this.buttonHeight,
    this.buttonRadius,
    this.buttonColor,
    this.zoneId,
    this.paqueteriaHabilitada = true,
    this.onSaved,
  }) : super(key: key);

  @override
  _ZonaCreatorWidgetState createState() => _ZonaCreatorWidgetState();
}

class _ZonaCreatorWidgetState extends State<ZonaCreatorWidget>
    with SingleTickerProviderStateMixin {
  static const String _darkMapStyle = '''[
    {"elementType": "geometry", "stylers": [{"color": "#242f3e"}]},
    {"elementType": "labels.text.fill", "stylers": [{"color": "#746855"}]},
    {"elementType": "labels.text.stroke", "stylers": [{"color": "#242f3e"}]},
    {
      "featureType": "administrative.locality",
      "elementType": "labels.text.fill",
      "stylers": [{"color": "#d59563"}]
    },
    {
      "featureType": "poi",
      "elementType": "labels.text.fill",
      "stylers": [{"color": "#d59563"}]
    },
    {
      "featureType": "poi.park",
      "elementType": "geometry",
      "stylers": [{"color": "#263c3f"}]
    },
    {
      "featureType": "poi.park",
      "elementType": "labels.text.fill",
      "stylers": [{"color": "#6b9a76"}]
    },
    {
      "featureType": "road",
      "elementType": "geometry",
      "stylers": [{"color": "#38414e"}]
    },
    {
      "featureType": "road",
      "elementType": "geometry.stroke",
      "stylers": [{"color": "#212a37"}]
    },
    {
      "featureType": "road",
      "elementType": "labels.text.fill",
      "stylers": [{"color": "#9ca5b3"}]
    },
    {
      "featureType": "road.highway",
      "elementType": "geometry",
      "stylers": [{"color": "#746855"}]
    },
    {
      "featureType": "road.highway",
      "elementType": "geometry.stroke",
      "stylers": [{"color": "#1f2835"}]
    },
    {
      "featureType": "road.highway",
      "elementType": "labels.text.fill",
      "stylers": [{"color": "#f3d19c"}]
    },
    {
      "featureType": "transit",
      "elementType": "geometry",
      "stylers": [{"color": "#2f3948"}]
    },
    {
      "featureType": "transit.station",
      "elementType": "labels.text.fill",
      "stylers": [{"color": "#d59563"}]
    },
    {
      "featureType": "water",
      "elementType": "geometry",
      "stylers": [{"color": "#17263c"}]
    },
    {
      "featureType": "water",
      "elementType": "labels.text.fill",
      "stylers": [{"color": "#515c6d"}]
    },
    {
      "featureType": "water",
      "elementType": "labels.text.stroke",
      "stylers": [{"color": "#17263c"}]
    }
  ]''';

  int _step = 0;
  int _activeTab = 0, _prevTab = 0;
  bool _isLoading = false;
  bool _isSaving = false;
  bool _hasError = false;

  final _nameCtrl = TextEditingController();
  String? _errorName;
  List<Map<String, dynamic>> _cats = [];
  final _costoCtrl = <String, TextEditingController>{};
  final _baseCtrl = <String, TextEditingController>{};
  final _errorCosto = <String, String?>{};
  final _errorBase = <String, String?>{};

  final _paqIds = ['sobres', 'mediana', 'grande'];
  final _paqCostoCtrl = <String, TextEditingController>{};
  final _paqBaseCtrl = <String, TextEditingController>{};
  final _errorPaqCosto = <String, String?>{};
  final _errorPaqBase = <String, String?>{};

  List<LatLng> _points = [];
  gmaps.GoogleMapController? _mapCtrl;
  gmaps.LatLng? _mapCenter;
  String _mapStyle = '';

  // Focus nodes
  final _nameFocusNode = FocusNode();
  final _catFocusNodes = <String, FocusNode>{};
  final _baseFocusNodes = <String, FocusNode>{};
  final _paqCostoFocusNodes = <String, FocusNode>{};
  final _paqBaseFocusNodes = <String, FocusNode>{};

  @override
  void initState() {
    super.initState();
    if (widget.zoneId == null) {
      _activeTab = 1;
    }
    _initializeData();
  }

  @override
  void didUpdateWidget(ZonaCreatorWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.zoneId != widget.zoneId) {
      _initializeData();
    }
  }

  void _initializeData() async {
    _step = 0;
    _hasError = false;

    for (var id in _paqIds) {
      _paqCostoCtrl[id] = TextEditingController();
      _paqBaseCtrl[id] = TextEditingController();
      _errorPaqCosto[id] = null;
      _errorPaqBase[id] = null;
      _paqCostoFocusNodes[id] = FocusNode();
      _paqBaseFocusNodes[id] = FocusNode();
    }

    await _loadCategories();

    if (widget.zoneId != null) {
      if (_zonaCache.containsKey(widget.zoneId)) {
        _loadFromCache(_zonaCache[widget.zoneId]!);
      } else {
        setState(() => _isLoading = true);
        try {
          final doc = await FirebaseFirestore.instance
              .collection('zonas')
              .doc(widget.zoneId)
              .get();

          if (doc.exists) {
            _zonaCache[widget.zoneId!] = doc.data()!;
            _loadFromCache(doc.data()!);
          } else {
            setState(() => _hasError = true);
          }
        } catch (e) {
          setState(() => _hasError = true);
          print('Error loading zone: $e');
        } finally {
          if (mounted) setState(() => _isLoading = false);
        }
      }
    }
  }

  Future<void> _loadCategories() async {
    try {
      final snap = await FirebaseFirestore.instance
          .collection('categorias')
          .limit(1)
          .get();

      if (snap.docs.isEmpty) {
        setState(() => _hasError = true);
        return;
      }

      final regs = (snap.docs.first.data()['registradas'] as List?) ?? [];
      _cats = regs.map((e) => Map<String, dynamic>.from(e as Map)).toList();

      for (var cat in _cats) {
        final id = cat['id'] as String;
        _costoCtrl[id] = TextEditingController();
        _baseCtrl[id] = TextEditingController();
        _errorCosto[id] = null;
        _errorBase[id] = null;
        _catFocusNodes[id] = FocusNode();
        _baseFocusNodes[id] = FocusNode();
      }
    } catch (e) {
      setState(() => _hasError = true);
      print('Error loading categories: $e');
    }
  }

  void _loadFromCache(Map<String, dynamic> z) {
    try {
      _nameCtrl.clear();
      _points.clear();

      _nameCtrl.text = z['nombre'] ?? '';

      final tarifMap = (z['tarifas'] as Map?) ?? {};
      tarifMap.forEach((catId, v) {
        if (_costoCtrl.containsKey(catId)) {
          _costoCtrl[catId]!.text =
              (v['costoPorKm'] as num?)?.toStringAsFixed(0) ?? '';
        }
        if (_baseCtrl.containsKey(catId)) {
          _baseCtrl[catId]!.text =
              (v['tarifaMinima'] as num?)?.toStringAsFixed(0) ?? '';
        }
      });

      if (widget.paqueteriaHabilitada) {
        final paqMap = (z['tarifasPaqueteria'] as Map?) ?? {};
        paqMap.forEach((id, vp) {
          if (_paqCostoCtrl.containsKey(id)) {
            _paqCostoCtrl[id]!.text =
                (vp['costoPorKm'] as num?)?.toStringAsFixed(0) ?? '';
          }
          if (_paqBaseCtrl.containsKey(id)) {
            _paqBaseCtrl[id]!.text =
                (vp['tarifaMinima'] as num?)?.toStringAsFixed(0) ?? '';
          }
        });
      }

      _points = (z['coordenadas'] as List? ?? [])
          .map((gp) => LatLng((gp as GeoPoint).latitude, gp.longitude))
          .toList();
    } catch (e) {
      setState(() => _hasError = true);
      print('Error loading from cache: $e');
    } finally {
      if (mounted) setState(() {});
    }
  }

  bool _validateForm() {
    bool isValid = true;
    final isEn = Localizations.localeOf(context).languageCode == 'en';

    if (_nameCtrl.text.trim().isEmpty) {
      _errorName =
          isEn ? 'Zone name is required' : 'Nombre de la zona es requerido';
      isValid = false;
      _nameFocusNode.requestFocus();
    } else {
      _errorName = null;
    }

    for (var cat in _cats) {
      final id = cat['id'] as String;
      if (_costoCtrl[id]!.text.isEmpty) {
        _errorCosto[id] = isEn ? 'Required field' : 'Campo requerido';
        isValid = false;
        if (isValid) _catFocusNodes[id]?.requestFocus();
      } else {
        _errorCosto[id] = null;
      }

      if (_baseCtrl[id]!.text.isEmpty) {
        _errorBase[id] = isEn ? 'Required field' : 'Campo requerido';
        isValid = false;
        if (isValid) _baseFocusNodes[id]?.requestFocus();
      } else {
        _errorBase[id] = null;
      }
    }

    if (widget.paqueteriaHabilitada) {
      for (var id in _paqIds) {
        if (_paqCostoCtrl[id]!.text.isEmpty) {
          _errorPaqCosto[id] = isEn ? 'Required field' : 'Campo requerido';
          isValid = false;
          if (isValid) _paqCostoFocusNodes[id]?.requestFocus();
        } else {
          _errorPaqCosto[id] = null;
        }

        if (_paqBaseCtrl[id]!.text.isEmpty) {
          _errorPaqBase[id] = isEn ? 'Required field' : 'Campo requerido';
          isValid = false;
          if (isValid) _paqBaseFocusNodes[id]?.requestFocus();
        } else {
          _errorPaqBase[id] = null;
        }
      }
    }

    if (_step == 1 && _points.length < 3) {
      isValid = false;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(isEn
                ? 'Draw at least 3 points on the map'
                : 'Dibuja al menos 3 puntos en el mapa')),
      );
    }

    setState(() {});
    return isValid;
  }

  void _onContinue() {
    if (!_validateForm()) return;
    setState(() => _step = 1);
  }

  void _onFieldChanged(String id, bool isCat) {
    if (_errorName != null && _nameCtrl.text.trim().isNotEmpty) {
      _errorName = null;
    }
    if (isCat) {
      if (_errorCosto[id] != null && _costoCtrl[id]!.text.isNotEmpty) {
        _errorCosto[id] = null;
      }
      if (_errorBase[id] != null && _baseCtrl[id]!.text.isNotEmpty) {
        _errorBase[id] = null;
      }
    } else {
      if (_errorPaqCosto[id] != null && _paqCostoCtrl[id]!.text.isNotEmpty) {
        _errorPaqCosto[id] = null;
      }
      if (_errorPaqBase[id] != null && _paqBaseCtrl[id]!.text.isNotEmpty) {
        _errorPaqBase[id] = null;
      }
    }
    setState(() {});
  }

  void _addPoint() {
    if (_mapCenter != null) {
      setState(() =>
          _points.add(LatLng(_mapCenter!.latitude, _mapCenter!.longitude)));
    }
  }

  void _undoPoint() {
    if (_points.isNotEmpty) {
      setState(() => _points.removeLast());
    }
  }

  Future<void> _saveZona() async {
    if (_isSaving) return;
    if (!_validateForm()) return;

    setState(() => _isSaving = true);

    try {
      final data = _prepareSaveData();
      final coll = FirebaseFirestore.instance.collection('zonas');

      if (widget.zoneId == null) {
        // Nueva zona - agregar campo registro
        data['registro'] = FieldValue.serverTimestamp();
        final docRef = await coll.add(data);
        _zonaCache[docRef.id] = data;
      } else {
        await coll.doc(widget.zoneId).update(data);
        _zonaCache[widget.zoneId!] = data;
      }

      widget.onSaved?.call();
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      setState(() => _hasError = true);
      print('Error saving zone: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al guardar: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  Map<String, dynamic> _prepareSaveData() {
    final tarifas = <String, Map<String, double>>{};
    for (var cat in _cats) {
      final id = cat['id'] as String;
      tarifas[id] = {
        'costoPorKm': double.tryParse(_costoCtrl[id]!.text) ?? 0,
        'tarifaMinima': double.tryParse(_baseCtrl[id]!.text) ?? 0,
      };
    }

    final paq = <String, Map<String, double>>{};
    if (widget.paqueteriaHabilitada) {
      for (var id in _paqIds) {
        paq[id] = {
          'costoPorKm': double.tryParse(_paqCostoCtrl[id]!.text) ?? 0,
          'tarifaMinima': double.tryParse(_paqBaseCtrl[id]!.text) ?? 0,
        };
      }
    }

    return {
      'nombre': _nameCtrl.text.trim(),
      'tarifas': tarifas,
      'tarifasPaqueteria': widget.paqueteriaHabilitada ? paq : {},
      'coordenadas':
          _points.map((p) => GeoPoint(p.latitude, p.longitude)).toList(),
      'ultimaActualizacion': FieldValue.serverTimestamp(),
    };
  }

  gmaps.LatLngBounds _boundsFor(List<LatLng> pts) {
    final lats = pts.map((p) => p.latitude);
    final lngs = pts.map((p) => p.longitude);
    return gmaps.LatLngBounds(
      southwest: gmaps.LatLng(lats.reduce(math.min), lngs.reduce(math.min)),
      northeast: gmaps.LatLng(lats.reduce(math.max), lngs.reduce(math.max)),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 48, color: Colors.red),
            SizedBox(height: 16),
            Text('Error loading widget data',
                style: TextStyle(fontSize: 18, color: Colors.red)),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _initializeData,
              child: Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (_isLoading &&
        widget.zoneId != null &&
        !_zonaCache.containsKey(widget.zoneId)) {
      return Center(child: CircularProgressIndicator());
    }

    final isEn = Localizations.localeOf(context).languageCode == 'en';
    final isDark = Theme.of(context).brightness == Brightness.dark;
    _mapStyle = isDark ? _darkMapStyle : '';

    // Colores personalizados
    final backgroundColor = isDark ? Color(0xFF141414) : Colors.white;
    final fieldColor = isDark ? Color(0xFF3F4042) : Colors.grey.shade100;
    final titleColor = isDark ? Colors.white : Colors.black;
    final fieldTextColor = isDark ? Color(0xFFCCCCCC) : Colors.black;
    final separatorColor = isDark ? Color(0xFF262626) : Colors.grey.shade300;
    final buttonColor = isDark
        ? Color(0xFF262626)
        : (widget.buttonColor ?? Theme.of(context).primaryColor);
    final tabSelectedColor = isDark ? Colors.white : Colors.black;
    final tabUnselectedColor = isDark ? Color(0xFF262626) : Colors.grey;
    final polygonColor = widget.buttonColor ?? Theme.of(context).primaryColor;

    return Container(
      color: backgroundColor,
      child: SizedBox(
        width: widget.width,
        height: widget.height,
        child: Column(
          children: [
            if (_step == 0)
              Expanded(
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  padding: EdgeInsets.only(bottom: 16),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: TextField(
                          controller: _nameCtrl,
                          focusNode: _nameFocusNode,
                          decoration: InputDecoration(
                            labelText: isEn ? 'Zone Name' : 'Nombre de la zona',
                            labelStyle: TextStyle(color: fieldTextColor),
                            errorText: _errorName,
                            filled: true,
                            fillColor: fieldColor,
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: separatorColor),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            errorStyle: TextStyle(color: Colors.red),
                          ),
                          style: TextStyle(color: fieldTextColor),
                          cursorColor: fieldTextColor,
                          onChanged: (_) => _onFieldChanged('', true),
                        ),
                      ),
                      if (widget.paqueteriaHabilitada) ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            children: List.generate(2, (ti) {
                              final txt = isEn
                                  ? ['Category', 'Shipping'][ti]
                                  : ['Categoría', 'Paquetería'][ti];
                              return Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    _prevTab = _activeTab;
                                    setState(() => _activeTab = ti);
                                  },
                                  child: AnimatedContainer(
                                    duration: Duration(milliseconds: 300),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 16),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: _activeTab == ti
                                              ? tabSelectedColor
                                              : separatorColor,
                                          width: _activeTab == ti ? 3 : 1,
                                        ),
                                      ),
                                    ),
                                    child: Text(
                                      txt,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: _activeTab == ti
                                            ? tabSelectedColor
                                            : tabUnselectedColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                        const SizedBox(height: 32),
                        AnimatedSwitcher(
                          duration: Duration(milliseconds: 400),
                          transitionBuilder: (child, anim) {
                            final beginOffset = widget.paqueteriaHabilitada
                                ? Offset(
                                    _activeTab > _prevTab ? 1 : -1,
                                    0,
                                  )
                                : Offset(0, 0);
                            return SlideTransition(
                              position: Tween<Offset>(
                                begin: beginOffset,
                                end: Offset.zero,
                              ).animate(anim),
                              child: child,
                            );
                          },
                          child: widget.paqueteriaHabilitada && _activeTab == 1
                              ? _buildPaqueteriaList(isEn, titleColor,
                                  separatorColor, fieldColor, fieldTextColor)
                              : _buildCategoryList(isEn, titleColor,
                                  separatorColor, fieldColor, fieldTextColor),
                        ),
                      ] else
                        _buildCategoryList(isEn, titleColor, separatorColor,
                            fieldColor, fieldTextColor),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            if (_step == 0)
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: SizedBox(
                  width: double.infinity,
                  height: widget.buttonHeight ?? 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonColor,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(widget.buttonRadius ?? 8),
                      ),
                      elevation: 0,
                    ),
                    onPressed: _onContinue,
                    child: Text(isEn ? 'Continue to map' : 'Continuar al mapa',
                        style: TextStyle(color: Colors.white)),
                  ),
                ),
              ),
            if (_step == 1)
              Expanded(child: _buildMapSection(polygonColor, buttonColor)),
            if (_step == 1)
              Padding(
                padding: const EdgeInsets.all(12),
                child: Builder(builder: (_) {
                  final isEn2 =
                      Localizations.localeOf(context).languageCode == 'en';
                  String label = widget.zoneId == null
                      ? (isEn2 ? 'Save zone' : 'Guardar zona')
                      : (isEn2 ? 'Save changes' : 'Guardar cambios');

                  return SizedBox(
                    width: double.infinity,
                    height: widget.buttonHeight ?? 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                widget.buttonRadius ?? 8)),
                        elevation: 0,
                      ),
                      onPressed: _saveZona,
                      child: _isSaving
                          ? SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation(Colors.white),
                              ),
                            )
                          : Text(label, style: TextStyle(color: Colors.white)),
                    ),
                  );
                }),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryList(bool isEn, Color titleColor, Color separatorColor,
      Color fieldColor, Color fieldTextColor) {
    return ListView.separated(
      key: ValueKey('cats'),
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: _cats.length,
      separatorBuilder: (_, __) => Divider(height: 24, color: separatorColor),
      itemBuilder: (_, i) {
        final cat = _cats[i];
        final id = cat['id'] as String;
        final name = isEn
            ? (cat['nombre_ingles'] as String?)
            : (cat['nombre'] as String?);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name ?? '',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: titleColor)),
              const SizedBox(height: 12),
              TextField(
                controller: _costoCtrl[id],
                focusNode: _catFocusNodes[id],
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: isEn ? 'Cost per km' : 'Costo por km',
                  labelStyle: TextStyle(color: fieldTextColor),
                  filled: true,
                  fillColor: fieldColor,
                  errorText: _errorCosto[id],
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: separatorColor),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  errorStyle: TextStyle(color: Colors.red),
                ),
                style: TextStyle(color: fieldTextColor),
                cursorColor: fieldTextColor,
                onChanged: (_) => _onFieldChanged(id, true),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _baseCtrl[id],
                focusNode: _baseFocusNodes[id],
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: isEn ? 'Base fare' : 'Tarifa base',
                  labelStyle: TextStyle(color: fieldTextColor),
                  filled: true,
                  fillColor: fieldColor,
                  errorText: _errorBase[id],
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: separatorColor),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  errorStyle: TextStyle(color: Colors.red),
                ),
                style: TextStyle(color: fieldTextColor),
                cursorColor: fieldTextColor,
                onChanged: (_) => _onFieldChanged(id, true),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPaqueteriaList(bool isEn, Color titleColor, Color separatorColor,
      Color fieldColor, Color fieldTextColor) {
    return ListView.separated(
      key: ValueKey('paq'),
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: _paqIds.length,
      separatorBuilder: (_, __) => Divider(height: 24, color: separatorColor),
      itemBuilder: (_, i) {
        final id = _paqIds[i];
        final label = isEn
            ? ['Envelope', 'Medium package', 'Large box'][i]
            : ['Sobre', 'Paquete mediano', 'Caja grande'][i];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: titleColor)),
              const SizedBox(height: 12),
              TextField(
                controller: _paqCostoCtrl[id],
                focusNode: _paqCostoFocusNodes[id],
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: isEn ? 'Cost per km' : 'Costo por km',
                  labelStyle: TextStyle(color: fieldTextColor),
                  filled: true,
                  fillColor: fieldColor,
                  errorText: _errorPaqCosto[id],
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: separatorColor),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  errorStyle: TextStyle(color: Colors.red),
                ),
                style: TextStyle(color: fieldTextColor),
                cursorColor: fieldTextColor,
                onChanged: (_) => _onFieldChanged(id, false),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _paqBaseCtrl[id],
                focusNode: _paqBaseFocusNodes[id],
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: isEn ? 'Base fare' : 'Tarifa base',
                  labelStyle: TextStyle(color: fieldTextColor),
                  filled: true,
                  fillColor: fieldColor,
                  errorText: _errorPaqBase[id],
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: separatorColor),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  errorStyle: TextStyle(color: Colors.red),
                ),
                style: TextStyle(color: fieldTextColor),
                cursorColor: fieldTextColor,
                onChanged: (_) => _onFieldChanged(id, false),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMapSection(Color polygonColor, Color buttonColor) {
    return Stack(
      children: [
        gmaps.GoogleMap(
          initialCameraPosition: gmaps.CameraPosition(
            target: _points.isNotEmpty
                ? gmaps.LatLng(_points.first.latitude, _points.first.longitude)
                : gmaps.LatLng(0, 0),
            zoom: _points.isNotEmpty ? 14 : 2,
          ),
          zoomControlsEnabled: false,
          myLocationButtonEnabled: false,
          mapToolbarEnabled: false,
          onMapCreated: (ctrl) async {
            _mapCtrl = ctrl;
            await _mapCtrl!.setMapStyle(_mapStyle);
            if (_points.isNotEmpty) {
              final b = _boundsFor(_points);
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _mapCtrl
                    ?.animateCamera(gmaps.CameraUpdate.newLatLngBounds(b, 50));
              });
            }
          },
          onCameraMove: (pos) => _mapCenter = pos.target,
          polygons: {
            if (_points.isNotEmpty)
              gmaps.Polygon(
                polygonId: gmaps.PolygonId('zone'),
                points: _points
                    .map((p) => gmaps.LatLng(p.latitude, p.longitude))
                    .toList(),
                fillColor: polygonColor.withOpacity(0.2),
                strokeColor: polygonColor,
                strokeWidth: 2,
              ),
          },
        ),
        const Center(
            child: Icon(Icons.location_on, size: 36, color: Colors.red)),
        if (kIsWeb)
          Positioned(
            bottom: 16,
            left: 16,
            child: Column(
              children: [
                FloatingActionButton(
                  heroTag: 'zoomIn',
                  mini: true,
                  backgroundColor: buttonColor,
                  elevation: 0,
                  onPressed: () =>
                      _mapCtrl?.animateCamera(gmaps.CameraUpdate.zoomIn()),
                  child: const Icon(Icons.zoom_in, color: Colors.white),
                ),
                const SizedBox(height: 8),
                FloatingActionButton(
                  heroTag: 'zoomOut',
                  mini: true,
                  backgroundColor: buttonColor,
                  elevation: 0,
                  onPressed: () =>
                      _mapCtrl?.animateCamera(gmaps.CameraUpdate.zoomOut()),
                  child: const Icon(Icons.zoom_out, color: Colors.white),
                ),
              ],
            ),
          ),
        Positioned(
          bottom: 16,
          right: 16,
          child: Column(
            children: [
              FloatingActionButton(
                heroTag: 'undo',
                mini: true,
                backgroundColor: buttonColor,
                elevation: 0,
                onPressed: _undoPoint,
                child: const Icon(Icons.undo, color: Colors.white),
              ),
              const SizedBox(height: 8),
              FloatingActionButton(
                heroTag: 'addPoint',
                mini: true,
                backgroundColor: buttonColor,
                elevation: 0,
                onPressed: _addPoint,
                child: const Icon(Icons.add, color: Colors.white),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _nameFocusNode.dispose();
    for (var c in _costoCtrl.values) c.dispose();
    for (var b in _baseCtrl.values) b.dispose();
    for (var c in _paqCostoCtrl.values) c.dispose();
    for (var b in _paqBaseCtrl.values) b.dispose();
    for (var fn in _catFocusNodes.values) fn.dispose();
    for (var fn in _baseFocusNodes.values) fn.dispose();
    for (var fn in _paqCostoFocusNodes.values) fn.dispose();
    for (var fn in _paqBaseFocusNodes.values) fn.dispose();
    super.dispose();
  }
}
