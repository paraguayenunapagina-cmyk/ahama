import '/flutter_flow/flutter_flow_util.dart';
import 'enviar_sugerencia_widget.dart' show EnviarSugerenciaWidget;
import 'package:flutter/material.dart';

class EnviarSugerenciaModel extends FlutterFlowModel<EnviarSugerenciaWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for sugerencia widget.
  FocusNode? sugerenciaFocusNode;
  TextEditingController? sugerenciaTextController;
  String? Function(BuildContext, String?)? sugerenciaTextControllerValidator;
  String? _sugerenciaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'l0yla53l' /* Escribe una sugerencia */,
      );
    }

    if (val.length < 10) {
      return FFLocalizations.of(context).getText(
        'b8i33h9v' /* Mínimo 10 caracteres */,
      );
    }
    if (val.length > 300) {
      return FFLocalizations.of(context).getText(
        'nhbprarw' /* Máximo 300 caracteres */,
      );
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    sugerenciaTextControllerValidator = _sugerenciaTextControllerValidator;
  }

  @override
  void dispose() {
    sugerenciaFocusNode?.dispose();
    sugerenciaTextController?.dispose();
  }
}
