import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'cancelar_viaje_widget.dart' show CancelarViajeWidget;
import 'package:flutter/material.dart';

class CancelarViajeModel extends FlutterFlowModel<CancelarViajeWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey2 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  // State field(s) for pasajero widget.
  String? pasajeroValue;
  FormFieldController<String>? pasajeroValueController;
  // State field(s) for conductor widget.
  String? conductorValue;
  FormFieldController<String>? conductorValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
