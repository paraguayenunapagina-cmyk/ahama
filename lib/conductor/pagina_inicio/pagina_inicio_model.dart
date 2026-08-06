import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pagina_inicio_widget.dart' show PaginaInicioWidget;
import 'package:flutter/material.dart';

class PaginaInicioModel extends FlutterFlowModel<PaginaInicioWidget> {
  ///  Local state fields for this page.

  String? categoria;

  bool contenedor = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - checkZoneForAddress] action in Button widget.
  String? resultadoZona;
  // Stores action output result for [Custom Action - calcularTarifaEnRuta] action in Button widget.
  double? tarifaCalculada;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
