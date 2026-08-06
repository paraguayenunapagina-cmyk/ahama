import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'agregar_yeditar_contacto_widget.dart' show AgregarYeditarContactoWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class AgregarYeditarContactoModel
    extends FlutterFlowModel<AgregarYeditarContactoWidget> {
  ///  Local state fields for this component.

  TelefonoStruct? infoTelefono;
  void updateInfoTelefonoStruct(Function(TelefonoStruct) updateFn) {
    updateFn(infoTelefono ??= TelefonoStruct());
  }

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for nombrePersona widget.
  FocusNode? nombrePersonaFocusNode;
  TextEditingController? nombrePersonaTextController;
  String? Function(BuildContext, String?)? nombrePersonaTextControllerValidator;
  String? _nombrePersonaTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'dpeyslya' /* Ingresa el nombre del contacto */,
      );
    }

    if (val.length < 3) {
      return FFLocalizations.of(context).getText(
        'm2ip4d60' /* Mínimo 3 caracteres */,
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
        'pa2imfvb' /* Ingresa un número de teléfono */,
      );
    }

    if (val.length < 8) {
      return FFLocalizations.of(context).getText(
        'zfhrhe7x' /* Mínimo 6 caracteres */,
      );
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    nombrePersonaTextControllerValidator =
        _nombrePersonaTextControllerValidator;
    telefonoTextControllerValidator = _telefonoTextControllerValidator;
  }

  @override
  void dispose() {
    nombrePersonaFocusNode?.dispose();
    nombrePersonaTextController?.dispose();

    telefonoFocusNode?.dispose();
    telefonoTextController?.dispose();
  }
}
