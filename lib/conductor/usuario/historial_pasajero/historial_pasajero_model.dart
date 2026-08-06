import '/conductor/usuario/componente_historial_pasajero/componente_historial_pasajero_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'historial_pasajero_widget.dart' show HistorialPasajeroWidget;
import 'package:flutter/material.dart';

class HistorialPasajeroModel extends FlutterFlowModel<HistorialPasajeroWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for componenteHistorialPasajero component.
  late ComponenteHistorialPasajeroModel componenteHistorialPasajeroModel;

  @override
  void initState(BuildContext context) {
    componenteHistorialPasajeroModel =
        createModel(context, () => ComponenteHistorialPasajeroModel());
  }

  @override
  void dispose() {
    componenteHistorialPasajeroModel.dispose();
  }
}
