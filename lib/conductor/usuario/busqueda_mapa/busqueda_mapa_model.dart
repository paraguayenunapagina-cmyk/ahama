import '/flutter_flow/flutter_flow_util.dart';
import 'busqueda_mapa_widget.dart' show BusquedaMapaWidget;
import 'package:flutter/material.dart';

class BusquedaMapaModel extends FlutterFlowModel<BusquedaMapaWidget> {
  ///  Local state fields for this component.

  LatLng? posicion;

  String? direccion;

  String? zoneId;

  bool zonaHabilitada = false;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
