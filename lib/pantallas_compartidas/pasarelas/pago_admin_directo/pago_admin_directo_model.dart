import '/flutter_flow/flutter_flow_util.dart';
import 'pago_admin_directo_widget.dart' show PagoAdminDirectoWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class PagoAdminDirectoModel extends FlutterFlowModel<PagoAdminDirectoWidget> {
  ///  Local state fields for this component.

  FFUploadedFile? fotopago;

  ///  State fields for stateful widgets in this component.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for titularCuenta widget.
  FocusNode? titularCuentaFocusNode;
  TextEditingController? titularCuentaTextController;
  String? Function(BuildContext, String?)? titularCuentaTextControllerValidator;
  // State field(s) for idtitular widget.
  FocusNode? idtitularFocusNode;
  TextEditingController? idtitularTextController;
  String? Function(BuildContext, String?)? idtitularTextControllerValidator;
  // State field(s) for numeroCuenta widget.
  FocusNode? numeroCuentaFocusNode;
  TextEditingController? numeroCuentaTextController;
  late MaskTextInputFormatter numeroCuentaMask;
  String? Function(BuildContext, String?)? numeroCuentaTextControllerValidator;
  // State field(s) for tipoCuenta widget.
  FocusNode? tipoCuentaFocusNode;
  TextEditingController? tipoCuentaTextController;
  String? Function(BuildContext, String?)? tipoCuentaTextControllerValidator;
  // State field(s) for entidadBancaria widget.
  FocusNode? entidadBancariaFocusNode;
  TextEditingController? entidadBancariaTextController;
  String? Function(BuildContext, String?)?
      entidadBancariaTextControllerValidator;
  // State field(s) for Checkboxbanco widget.
  bool? checkboxbancoValue;
  // Stores action output result for [Custom Action - upsertCuentasPagosAdmin] action in Button widget.
  bool? crearCuenta;
  bool isDataUploading_uploadDataKgrcvb = false;
  FFUploadedFile uploadedLocalFile_uploadDataKgrcvb =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_uploadDataBcv = false;
  FFUploadedFile uploadedLocalFile_uploadDataBcv =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataBcv = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    titularCuentaFocusNode?.dispose();
    titularCuentaTextController?.dispose();

    idtitularFocusNode?.dispose();
    idtitularTextController?.dispose();

    numeroCuentaFocusNode?.dispose();
    numeroCuentaTextController?.dispose();

    tipoCuentaFocusNode?.dispose();
    tipoCuentaTextController?.dispose();

    entidadBancariaFocusNode?.dispose();
    entidadBancariaTextController?.dispose();
  }
}
