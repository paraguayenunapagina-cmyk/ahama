import '/flutter_flow/flutter_flow_util.dart';
import 'ofrecer_precio_widget.dart' show OfrecerPrecioWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class OfrecerPrecioModel extends FlutterFlowModel<OfrecerPrecioWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for precio widget.
  FocusNode? precioFocusNode;
  TextEditingController? precioTextController;
  late MaskTextInputFormatter precioMask;
  String? Function(BuildContext, String?)? precioTextControllerValidator;
  String? _precioTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'gow57mf5' /* Ingresa una tarifa para tu via... */,
      );
    }

    if (val.length < 3) {
      return FFLocalizations.of(context).getText(
        'aww8tefg' /* 3 números como mínimo */,
      );
    }

    return null;
  }

  // State field(s) for nota widget.
  FocusNode? notaFocusNode;
  TextEditingController? notaTextController;
  String? Function(BuildContext, String?)? notaTextControllerValidator;
  // Stores action output result for [Custom Action - solicitarServicio] action in Button widget.
  String? solicitarServicioFinal1;
  // Stores action output result for [Custom Action - solicitarServicio] action in Button widget.
  String? solicitarServicioFinal2;

  @override
  void initState(BuildContext context) {
    precioTextControllerValidator = _precioTextControllerValidator;
  }

  @override
  void dispose() {
    precioFocusNode?.dispose();
    precioTextController?.dispose();

    notaFocusNode?.dispose();
    notaTextController?.dispose();
  }
}
