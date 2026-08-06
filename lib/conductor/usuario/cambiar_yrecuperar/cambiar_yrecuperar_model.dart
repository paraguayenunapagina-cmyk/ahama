import '/flutter_flow/flutter_flow_util.dart';
import 'cambiar_yrecuperar_widget.dart' show CambiarYrecuperarWidget;
import 'package:flutter/material.dart';

class CambiarYrecuperarModel extends FlutterFlowModel<CambiarYrecuperarWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for correo widget.
  FocusNode? correoFocusNode;
  TextEditingController? correoTextController;
  String? Function(BuildContext, String?)? correoTextControllerValidator;
  String? _correoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ldz5mucw' /* Ingresa la información solicit... */,
      );
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    correoTextControllerValidator = _correoTextControllerValidator;
  }

  @override
  void dispose() {
    correoFocusNode?.dispose();
    correoTextController?.dispose();
  }
}
