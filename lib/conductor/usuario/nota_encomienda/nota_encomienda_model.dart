import '/flutter_flow/flutter_flow_util.dart';
import 'nota_encomienda_widget.dart' show NotaEncomiendaWidget;
import 'package:flutter/material.dart';

class NotaEncomiendaModel extends FlutterFlowModel<NotaEncomiendaWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for nota widget.
  FocusNode? notaFocusNode;
  TextEditingController? notaTextController;
  String? Function(BuildContext, String?)? notaTextControllerValidator;
  String? _notaTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'preuzi1o' /* Ingresa la descripción del env... */,
      );
    }

    if (val.length < 5) {
      return FFLocalizations.of(context).getText(
        '3cl3gs65' /* Mínimo 5 caracteres */,
      );
    }
    if (val.length > 300) {
      return FFLocalizations.of(context).getText(
        '3q2qhp0m' /* Máximo 300 caracteres */,
      );
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    notaTextControllerValidator = _notaTextControllerValidator;
  }

  @override
  void dispose() {
    notaFocusNode?.dispose();
    notaTextController?.dispose();
  }
}
