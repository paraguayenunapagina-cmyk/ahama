import '/conductor/side_bar_conductor/side_bar_conductor_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'conectado_widget.dart' show ConectadoWidget;
import 'package:flutter/material.dart';

class ConectadoModel extends FlutterFlowModel<ConectadoWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - stopLocationUpdates] action in MapaServiciosCalor widget.
  bool? detenerPorFaltaDeSaldo;
  // State field(s) for Switch widget.
  bool? switchValue;
  // Stores action output result for [Custom Action - stopLocationUpdates] action in Switch widget.
  bool? desconectarConductor;
  // Model for sideBarConductor component.
  late SideBarConductorModel sideBarConductorModel;

  @override
  void initState(BuildContext context) {
    sideBarConductorModel = createModel(context, () => SideBarConductorModel());
  }

  @override
  void dispose() {
    sideBarConductorModel.dispose();
  }
}
