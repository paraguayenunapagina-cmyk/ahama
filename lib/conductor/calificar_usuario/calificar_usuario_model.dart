import '/flutter_flow/flutter_flow_util.dart';
import 'calificar_usuario_widget.dart' show CalificarUsuarioWidget;
import 'package:flutter/material.dart';

class CalificarUsuarioModel extends FlutterFlowModel<CalificarUsuarioWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for RatingBarRepartidor widget.
  double? ratingBarRepartidorValue;
  // State field(s) for comentarioRepartidor widget.
  FocusNode? comentarioRepartidorFocusNode;
  TextEditingController? comentarioRepartidorTextController;
  String? Function(BuildContext, String?)?
      comentarioRepartidorTextControllerValidator;
  String? _comentarioRepartidorTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'tg2v1x92' /* Debes agregar un comentario */,
      );
    }

    if (val.length < 4) {
      return FFLocalizations.of(context).getText(
        'q27ok91a' /* Mínimo 4 caracteres */,
      );
    }

    return null;
  }

  // Stores action output result for [Custom Action - procesarCalificacionTransporte] action in Button widget.
  bool? terminarServicio;

  @override
  void initState(BuildContext context) {
    comentarioRepartidorTextControllerValidator =
        _comentarioRepartidorTextControllerValidator;
  }

  @override
  void dispose() {
    comentarioRepartidorFocusNode?.dispose();
    comentarioRepartidorTextController?.dispose();
  }
}
