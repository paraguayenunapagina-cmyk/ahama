import '/conductor/componente_historial_conductor/componente_historial_conductor_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'historial_servicios_widget.dart' show HistorialServiciosWidget;
import 'package:flutter/material.dart';

class HistorialServiciosModel
    extends FlutterFlowModel<HistorialServiciosWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for componenteHistorialConductor component.
  late ComponenteHistorialConductorModel componenteHistorialConductorModel;

  @override
  void initState(BuildContext context) {
    componenteHistorialConductorModel =
        createModel(context, () => ComponenteHistorialConductorModel());
  }

  @override
  void dispose() {
    componenteHistorialConductorModel.dispose();
  }
}
