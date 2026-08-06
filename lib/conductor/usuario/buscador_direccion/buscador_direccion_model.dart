import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'buscador_direccion_widget.dart' show BuscadorDireccionWidget;
import 'package:flutter/material.dart';

class BuscadorDireccionModel extends FlutterFlowModel<BuscadorDireccionWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for BuscarAddress widget.
  FocusNode? buscarAddressFocusNode;
  TextEditingController? buscarAddressTextController;
  String? Function(BuildContext, String?)? buscarAddressTextControllerValidator;
  // Stores action output result for [Backend Call - API (PlacesAutocomplete)] action in BuscarAddress widget.
  ApiCallResponse? apiResult8nn;
  // Stores action output result for [Backend Call - API (GooglePlacesDetails)] action in Column widget.
  ApiCallResponse? detailsPlace;
  // Stores action output result for [Custom Action - checkZoneForAddress] action in Column widget.
  String? resultado;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    buscarAddressFocusNode?.dispose();
    buscarAddressTextController?.dispose();
  }
}
