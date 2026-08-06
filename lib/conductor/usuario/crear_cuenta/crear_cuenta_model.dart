import '/flutter_flow/flutter_flow_util.dart';
import 'crear_cuenta_widget.dart' show CrearCuentaWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CrearCuentaModel extends FlutterFlowModel<CrearCuentaWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for nombre widget.
  FocusNode? nombreFocusNode;
  TextEditingController? nombreTextController;
  String? Function(BuildContext, String?)? nombreTextControllerValidator;
  String? _nombreTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'dsuh1k0f' /* Ingresa tu nombre */,
      );
    }

    if (val.length < 3) {
      return FFLocalizations.of(context).getText(
        'rwrff9em' /* Mínimo 3 caracteres */,
      );
    }

    return null;
  }

  // State field(s) for apellido widget.
  FocusNode? apellidoFocusNode;
  TextEditingController? apellidoTextController;
  String? Function(BuildContext, String?)? apellidoTextControllerValidator;
  String? _apellidoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'cs9wkaj0' /* Ingresa tu apellido */,
      );
    }

    if (val.length < 3) {
      return FFLocalizations.of(context).getText(
        'vk6wtz8r' /* Mínimo 3 caracteres */,
      );
    }

    return null;
  }

  // State field(s) for correo widget.
  FocusNode? correoFocusNode;
  TextEditingController? correoTextController;
  String? Function(BuildContext, String?)? correoTextControllerValidator;
  String? _correoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ypi848iq' /* Ingresa un correo válido */,
      );
    }

    if (val.length < 6) {
      return FFLocalizations.of(context).getText(
        'npmxdu39' /* Mínimo 6 caracteres */,
      );
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'gr2zmsvz' /* Ingresa un correo válido */,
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
        'lvcqhgjz' /* Ingresa una contraseña válida */,
      );
    }

    if (val.length < 6) {
      return FFLocalizations.of(context).getText(
        '0dsqvbda' /* Al menos 6 caracteres */,
      );
    }

    return null;
  }

  // State field(s) for telefono widget.
  FocusNode? telefonoFocusNode;
  TextEditingController? telefonoTextController;
  late MaskTextInputFormatter telefonoMask;
  String? Function(BuildContext, String?)? telefonoTextControllerValidator;
  String? _telefonoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'ujqv22e4' /* Ingresa tu número de teléfono */,
      );
    }

    if (val.length < 7) {
      return FFLocalizations.of(context).getText(
        'pkcjtved' /* Mínimo 7 caracteres */,
      );
    }
    if (val.length > 15) {
      return FFLocalizations.of(context).getText(
        '1e4x27ak' /* Máximo 15 caracteres */,
      );
    }
    if (!RegExp('^[0-9]+\$').hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'l1s1raiu' /* Solo se permiten números */,
      );
    }
    return null;
  }

  // State field(s) for Checkbox widget.
  bool? checkboxValue;

  @override
  void initState(BuildContext context) {
    nombreTextControllerValidator = _nombreTextControllerValidator;
    apellidoTextControllerValidator = _apellidoTextControllerValidator;
    correoTextControllerValidator = _correoTextControllerValidator;
    claveVisibility = false;
    claveTextControllerValidator = _claveTextControllerValidator;
    telefonoTextControllerValidator = _telefonoTextControllerValidator;
  }

  @override
  void dispose() {
    nombreFocusNode?.dispose();
    nombreTextController?.dispose();

    apellidoFocusNode?.dispose();
    apellidoTextController?.dispose();

    correoFocusNode?.dispose();
    correoTextController?.dispose();

    claveFocusNode?.dispose();
    claveTextController?.dispose();

    telefonoFocusNode?.dispose();
    telefonoTextController?.dispose();
  }
}
