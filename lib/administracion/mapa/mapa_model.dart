import '/administracion/navegacion/navegacion_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'mapa_widget.dart' show MapaWidget;
import 'package:flutter/material.dart';

class MapaModel extends FlutterFlowModel<MapaWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for navegacion component.
  late NavegacionModel navegacionModel1;
  // Model for navegacion component.
  late NavegacionModel navegacionModel2;

  @override
  void initState(BuildContext context) {
    navegacionModel1 = createModel(context, () => NavegacionModel());
    navegacionModel2 = createModel(context, () => NavegacionModel());
  }

  @override
  void dispose() {
    navegacionModel1.dispose();
    navegacionModel2.dispose();
  }
}
