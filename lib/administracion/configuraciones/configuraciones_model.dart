import '/backend/custom_cloud_functions/custom_cloud_function_response_manager.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'configuraciones_widget.dart' show ConfiguracionesWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class ConfiguracionesModel extends FlutterFlowModel<ConfiguracionesWidget> {
  ///  Local state fields for this component.

  FFUploadedFile? fotopago;

  ///  State fields for stateful widgets in this component.

  // State field(s) for switchSUBASTA widget.
  bool? switchSUBASTAValue1;
  // State field(s) for Porcentajeporservicios widget.
  FocusNode? porcentajeporserviciosFocusNode;
  TextEditingController? porcentajeporserviciosTextController;
  late MaskTextInputFormatter porcentajeporserviciosMask;
  String? Function(BuildContext, String?)?
      porcentajeporserviciosTextControllerValidator;
  // State field(s) for Nmerodesoporte widget.
  FocusNode? nmerodesoporteFocusNode;
  TextEditingController? nmerodesoporteTextController;
  late MaskTextInputFormatter nmerodesoporteMask;
  String? Function(BuildContext, String?)?
      nmerodesoporteTextControllerValidator;
  // State field(s) for Nmeroemergencias widget.
  FocusNode? nmeroemergenciasFocusNode;
  TextEditingController? nmeroemergenciasTextController;
  late MaskTextInputFormatter nmeroemergenciasMask;
  String? Function(BuildContext, String?)?
      nmeroemergenciasTextControllerValidator;
  // State field(s) for Frecuenciaderastreometros widget.
  FocusNode? frecuenciaderastreometrosFocusNode;
  TextEditingController? frecuenciaderastreometrosTextController;
  late MaskTextInputFormatter frecuenciaderastreometrosMask;
  String? Function(BuildContext, String?)?
      frecuenciaderastreometrosTextControllerValidator;
  // State field(s) for Radiodenotificacinconductores widget.
  FocusNode? radiodenotificacinconductoresFocusNode;
  TextEditingController? radiodenotificacinconductoresTextController;
  late MaskTextInputFormatter radiodenotificacinconductoresMask;
  String? Function(BuildContext, String?)?
      radiodenotificacinconductoresTextControllerValidator;
  // State field(s) for Radiobuscadormetros widget.
  FocusNode? radiobuscadormetrosFocusNode;
  TextEditingController? radiobuscadormetrosTextController;
  late MaskTextInputFormatter radiobuscadormetrosMask;
  String? Function(BuildContext, String?)?
      radiobuscadormetrosTextControllerValidator;
  // State field(s) for Nombreapp widget.
  FocusNode? nombreappFocusNode;
  TextEditingController? nombreappTextController;
  String? Function(BuildContext, String?)? nombreappTextControllerValidator;
  // State field(s) for ISO widget.
  FocusNode? isoFocusNode;
  TextEditingController? isoTextController;
  String? Function(BuildContext, String?)? isoTextControllerValidator;
  // State field(s) for Currency widget.
  FocusNode? currencyFocusNode;
  TextEditingController? currencyTextController;
  String? Function(BuildContext, String?)? currencyTextControllerValidator;
  // State field(s) for politicas widget.
  FocusNode? politicasFocusNode;
  TextEditingController? politicasTextController;
  String? Function(BuildContext, String?)? politicasTextControllerValidator;
  // State field(s) for switchSUBASTA widget.
  bool? switchSUBASTAValue2;
  // State field(s) for switchTARJETA widget.
  bool? switchTARJETAValue;
  // State field(s) for switchPAQUETERIA widget.
  bool? switchPAQUETERIAValue;
  // State field(s) for switchTWILIOSwitch widget.
  bool? switchTWILIOSwitchValue;
  // State field(s) for AccountSid-Twilio widget.
  FocusNode? accountSidTwilioFocusNode;
  TextEditingController? accountSidTwilioTextController;
  String? Function(BuildContext, String?)?
      accountSidTwilioTextControllerValidator;
  // State field(s) for authToken-Twilio widget.
  FocusNode? authTokenTwilioFocusNode;
  TextEditingController? authTokenTwilioTextController;
  String? Function(BuildContext, String?)?
      authTokenTwilioTextControllerValidator;
  // State field(s) for ServiceSID-Twilio widget.
  FocusNode? serviceSIDTwilioFocusNode;
  TextEditingController? serviceSIDTwilioTextController;
  String? Function(BuildContext, String?)?
      serviceSIDTwilioTextControllerValidator;
  // State field(s) for Onesignal-Appid widget.
  FocusNode? onesignalAppidFocusNode;
  TextEditingController? onesignalAppidTextController;
  String? Function(BuildContext, String?)?
      onesignalAppidTextControllerValidator;
  // State field(s) for Onesignal-Idchannel widget.
  FocusNode? onesignalIdchannelFocusNode;
  TextEditingController? onesignalIdchannelTextController;
  String? Function(BuildContext, String?)?
      onesignalIdchannelTextControllerValidator;
  // State field(s) for OneSignal-RestAPIKey widget.
  FocusNode? oneSignalRestAPIKeyFocusNode;
  TextEditingController? oneSignalRestAPIKeyTextController;
  String? Function(BuildContext, String?)?
      oneSignalRestAPIKeyTextControllerValidator;
  // Stores action output result for [Cloud Function - actualizarRemoteConfig] action in Button widget.
  ActualizarRemoteConfigCloudFunctionCallResponse? cloudFunctionsq6P;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    porcentajeporserviciosFocusNode?.dispose();
    porcentajeporserviciosTextController?.dispose();

    nmerodesoporteFocusNode?.dispose();
    nmerodesoporteTextController?.dispose();

    nmeroemergenciasFocusNode?.dispose();
    nmeroemergenciasTextController?.dispose();

    frecuenciaderastreometrosFocusNode?.dispose();
    frecuenciaderastreometrosTextController?.dispose();

    radiodenotificacinconductoresFocusNode?.dispose();
    radiodenotificacinconductoresTextController?.dispose();

    radiobuscadormetrosFocusNode?.dispose();
    radiobuscadormetrosTextController?.dispose();

    nombreappFocusNode?.dispose();
    nombreappTextController?.dispose();

    isoFocusNode?.dispose();
    isoTextController?.dispose();

    currencyFocusNode?.dispose();
    currencyTextController?.dispose();

    politicasFocusNode?.dispose();
    politicasTextController?.dispose();

    accountSidTwilioFocusNode?.dispose();
    accountSidTwilioTextController?.dispose();

    authTokenTwilioFocusNode?.dispose();
    authTokenTwilioTextController?.dispose();

    serviceSIDTwilioFocusNode?.dispose();
    serviceSIDTwilioTextController?.dispose();

    onesignalAppidFocusNode?.dispose();
    onesignalAppidTextController?.dispose();

    onesignalIdchannelFocusNode?.dispose();
    onesignalIdchannelTextController?.dispose();

    oneSignalRestAPIKeyFocusNode?.dispose();
    oneSignalRestAPIKeyTextController?.dispose();
  }
}
