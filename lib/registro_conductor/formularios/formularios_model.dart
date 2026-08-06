import '/flutter_flow/flutter_flow_util.dart';
import 'formularios_widget.dart' show FormulariosWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class FormulariosModel extends FlutterFlowModel<FormulariosWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  bool isDataUploading_uploadDataR4u = false;
  FFUploadedFile uploadedLocalFile_uploadDataR4u =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataR4u = '';

  // State field(s) for nombre widget.
  FocusNode? nombreFocusNode;
  TextEditingController? nombreTextController;
  String? Function(BuildContext, String?)? nombreTextControllerValidator;
  // State field(s) for apellido widget.
  FocusNode? apellidoFocusNode;
  TextEditingController? apellidoTextController;
  String? Function(BuildContext, String?)? apellidoTextControllerValidator;
  // State field(s) for marca widget.
  FocusNode? marcaFocusNode;
  TextEditingController? marcaTextController;
  String? Function(BuildContext, String?)? marcaTextControllerValidator;
  String? _marcaTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'h9a7c98e' /* Ingresa la marca del vehículo */,
      );
    }

    if (val.length < 3) {
      return FFLocalizations.of(context).getText(
        '3v4gatw4' /* Mínimo 3 caracteres */,
      );
    }
    if (val.length > 10) {
      return FFLocalizations.of(context).getText(
        'st9dcx0j' /* Máximo 10 caracteres */,
      );
    }

    return null;
  }

  // State field(s) for modelo widget.
  FocusNode? modeloFocusNode;
  TextEditingController? modeloTextController;
  String? Function(BuildContext, String?)? modeloTextControllerValidator;
  String? _modeloTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'wq5tbvnp' /* Ingresa el modelo del vehículo */,
      );
    }

    if (val.length < 1) {
      return FFLocalizations.of(context).getText(
        'd2hpzys3' /* Mínimo 1 caracter */,
      );
    }
    if (val.length > 10) {
      return FFLocalizations.of(context).getText(
        'n1lxj64q' /* Máximo 10 caracteres */,
      );
    }

    return null;
  }

  // State field(s) for placas widget.
  FocusNode? placasFocusNode;
  TextEditingController? placasTextController;
  String? Function(BuildContext, String?)? placasTextControllerValidator;
  String? _placasTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '3tt5y2lp' /* Ingresa las placas del vehícul... */,
      );
    }

    if (val.length < 3) {
      return FFLocalizations.of(context).getText(
        '3x9dyw8j' /* Mínimo 3 caracteres */,
      );
    }
    if (val.length > 10) {
      return FFLocalizations.of(context).getText(
        'hzan58qh' /* Mínimo 10 caracteres */,
      );
    }

    return null;
  }

  // State field(s) for ano widget.
  FocusNode? anoFocusNode;
  TextEditingController? anoTextController;
  late MaskTextInputFormatter anoMask;
  String? Function(BuildContext, String?)? anoTextControllerValidator;
  String? _anoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'e1y4lk7s' /* Ingresa el año del vehículo */,
      );
    }

    if (val.length < 4) {
      return FFLocalizations.of(context).getText(
        'htevwkfy' /* Mínimo 4 caracteres */,
      );
    }
    if (val.length > 4) {
      return FFLocalizations.of(context).getText(
        'gvjnmuoi' /* Máximo 4 caracteres */,
      );
    }

    return null;
  }

  bool isDataUploading_uploadDataI98 = false;
  FFUploadedFile uploadedLocalFile_uploadDataI98 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataI98 = '';

  bool isDataUploading_uploadDataI98jk = false;
  FFUploadedFile uploadedLocalFile_uploadDataI98jk =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataI98jk = '';

  bool isDataUploading_uploadDataI98786 = false;
  FFUploadedFile uploadedLocalFile_uploadDataI98786 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataI98786 = '';

  bool isDataUploading_uploadDataI98jkfg = false;
  FFUploadedFile uploadedLocalFile_uploadDataI98jkfg =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataI98jkfg = '';

  bool isDataUploading_uploadData1ai = false;
  FFUploadedFile uploadedLocalFile_uploadData1ai =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData1ai = '';

  bool isDataUploading_uploadDataKjx = false;
  FFUploadedFile uploadedLocalFile_uploadDataKjx =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataKjx = '';

  bool isDataUploading_uploadDataKjxfgdf = false;
  FFUploadedFile uploadedLocalFile_uploadDataKjxfgdf =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataKjxfgdf = '';

  @override
  void initState(BuildContext context) {
    marcaTextControllerValidator = _marcaTextControllerValidator;
    modeloTextControllerValidator = _modeloTextControllerValidator;
    placasTextControllerValidator = _placasTextControllerValidator;
    anoTextControllerValidator = _anoTextControllerValidator;
  }

  @override
  void dispose() {
    nombreFocusNode?.dispose();
    nombreTextController?.dispose();

    apellidoFocusNode?.dispose();
    apellidoTextController?.dispose();

    marcaFocusNode?.dispose();
    marcaTextController?.dispose();

    modeloFocusNode?.dispose();
    modeloTextController?.dispose();

    placasFocusNode?.dispose();
    placasTextController?.dispose();

    anoFocusNode?.dispose();
    anoTextController?.dispose();
  }
}
