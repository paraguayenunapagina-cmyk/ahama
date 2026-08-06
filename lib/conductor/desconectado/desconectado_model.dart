import '/conductor/side_bar_conductor/side_bar_conductor_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'desconectado_widget.dart' show DesconectadoWidget;
import 'package:flutter/material.dart';

class DesconectadoModel extends FlutterFlowModel<DesconectadoWidget> {
  ///  State fields for stateful widgets in this page.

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
