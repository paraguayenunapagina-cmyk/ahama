import '/flutter_flow/flutter_flow_util.dart';
import 'detalle_usuario_widget.dart' show DetalleUsuarioWidget;
import 'package:flutter/material.dart';

class DetalleUsuarioModel extends FlutterFlowModel<DetalleUsuarioWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for nombreProducto widget.
  FocusNode? nombreProductoFocusNode;
  TextEditingController? nombreProductoTextController;
  String? Function(BuildContext, String?)?
      nombreProductoTextControllerValidator;
  // State field(s) for precioOriginal widget.
  FocusNode? precioOriginalFocusNode1;
  TextEditingController? precioOriginalTextController1;
  String? Function(BuildContext, String?)?
      precioOriginalTextController1Validator;
  // State field(s) for precioOriginal widget.
  FocusNode? precioOriginalFocusNode2;
  TextEditingController? precioOriginalTextController2;
  String? Function(BuildContext, String?)?
      precioOriginalTextController2Validator;
  // State field(s) for precioOriginal widget.
  FocusNode? precioOriginalFocusNode3;
  TextEditingController? precioOriginalTextController3;
  String? Function(BuildContext, String?)?
      precioOriginalTextController3Validator;
  // Stores action output result for [Custom Action - changeUserStatus] action in Button widget.
  bool? changeStatus;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nombreProductoFocusNode?.dispose();
    nombreProductoTextController?.dispose();

    precioOriginalFocusNode1?.dispose();
    precioOriginalTextController1?.dispose();

    precioOriginalFocusNode2?.dispose();
    precioOriginalTextController2?.dispose();

    precioOriginalFocusNode3?.dispose();
    precioOriginalTextController3?.dispose();
  }
}
