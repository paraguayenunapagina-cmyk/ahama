import '/flutter_flow/flutter_flow_util.dart';
import 'ofertar_widget.dart' show OfertarWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class OfertarModel extends FlutterFlowModel<OfertarWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for ofertaConductor widget.
  FocusNode? ofertaConductorFocusNode;
  TextEditingController? ofertaConductorTextController;
  late MaskTextInputFormatter ofertaConductorMask;
  String? Function(BuildContext, String?)?
      ofertaConductorTextControllerValidator;
  String? _ofertaConductorTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '5g1tgk09' /* precio is required */,
      );
    }

    return null;
  }

  // Stores action output result for [Custom Action - editarPrecioContraoferta] action in Button widget.
  bool? editarOferta;

  @override
  void initState(BuildContext context) {
    ofertaConductorTextControllerValidator =
        _ofertaConductorTextControllerValidator;
  }

  @override
  void dispose() {
    ofertaConductorFocusNode?.dispose();
    ofertaConductorTextController?.dispose();
  }
}
