import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'notificacion_enviar_widget.dart' show NotificacionEnviarWidget;
import 'package:flutter/material.dart';

class NotificacionEnviarModel
    extends FlutterFlowModel<NotificacionEnviarWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for titulo widget.
  FocusNode? tituloFocusNode;
  TextEditingController? tituloTextController;
  String? Function(BuildContext, String?)? tituloTextControllerValidator;
  String? _tituloTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'q1vmgv3d' /* Ingresa un titulo */,
      );
    }

    if (val.length < 10) {
      return FFLocalizations.of(context).getText(
        'xun52not' /* Mínimo 5 caracteres */,
      );
    }
    if (val.length > 30) {
      return FFLocalizations.of(context).getText(
        '9zzvdgj3' /* Máximo 30 caracteres */,
      );
    }

    return null;
  }

  // State field(s) for Descripcion widget.
  FocusNode? descripcionFocusNode;
  TextEditingController? descripcionTextController;
  String? Function(BuildContext, String?)? descripcionTextControllerValidator;
  String? _descripcionTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'lciqkd6l' /* Ingresa un mensaje */,
      );
    }

    if (val.length < 10) {
      return FFLocalizations.of(context).getText(
        'qeug27no' /* Mínimo 20 caracteres */,
      );
    }
    if (val.length > 150) {
      return FFLocalizations.of(context).getText(
        'umiv87pm' /* Máximo 150 caracteres */,
      );
    }

    return null;
  }

  // Stores action output result for [Custom Action - sendNotificationByTipo] action in Button widget.
  bool? respuesta;

  @override
  void initState(BuildContext context) {
    tituloTextControllerValidator = _tituloTextControllerValidator;
    descripcionTextControllerValidator = _descripcionTextControllerValidator;
  }

  @override
  void dispose() {
    tituloFocusNode?.dispose();
    tituloTextController?.dispose();

    descripcionFocusNode?.dispose();
    descripcionTextController?.dispose();
  }
}
