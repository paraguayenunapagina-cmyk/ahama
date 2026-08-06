import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pantalla_de_inicio_widget.dart' show PantallaDeInicioWidget;
import 'package:flutter/material.dart';

class PantallaDeInicioModel extends FlutterFlowModel<PantallaDeInicioWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for PageViewInicial widget.
  PageController? pageViewInicialController;

  int get pageViewInicialCurrentIndex => pageViewInicialController != null &&
          pageViewInicialController!.hasClients &&
          pageViewInicialController!.page != null
      ? pageViewInicialController!.page!.round()
      : 0;
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for correo widget.
  FocusNode? correoFocusNode;
  TextEditingController? correoTextController;
  String? Function(BuildContext, String?)? correoTextControllerValidator;
  String? _correoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'pzlabmc9' /* Ingresa un correo electrónico */,
      );
    }

    if (val.length < 6) {
      return FFLocalizations.of(context).getText(
        'pe9t7r0r' /* Mínimo 6 caracteres */,
      );
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '9zinu2lm' /* Ingresa un correo válido */,
      );
    }
    return null;
  }

  // State field(s) for clave widget.
  FocusNode? claveFocusNode;
  TextEditingController? claveTextController;
  late bool claveVisibility;
  String? Function(BuildContext, String?)? claveTextControllerValidator;
  String? _claveTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ms8ycrlq' /* Ingresa una contraseña válida */,
      );
    }

    if (val.length < 6) {
      return FFLocalizations.of(context).getText(
        'j0fn1gat' /* Al menos 6 caracteres */,
      );
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    correoTextControllerValidator = _correoTextControllerValidator;
    claveVisibility = false;
    claveTextControllerValidator = _claveTextControllerValidator;
  }

  @override
  void dispose() {
    correoFocusNode?.dispose();
    correoTextController?.dispose();

    claveFocusNode?.dispose();
    claveTextController?.dispose();
  }
}
