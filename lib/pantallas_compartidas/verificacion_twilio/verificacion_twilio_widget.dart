import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/conductor/usuario/bandera/bandera_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/services.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';
import 'verificacion_twilio_model.dart';
export 'verificacion_twilio_model.dart';

class VerificacionTwilioWidget extends StatefulWidget {
  const VerificacionTwilioWidget({
    super.key,
    required this.modo,
  });

  /// Aca colocamos si modo es "actualización" o "verificación" o "registro"  si
  /// es actualizacion significa que vamos actualizar el numero de telefono
  /// actual, si es verificacion significa que vamos a verificar el numero de
  /// teléfono por primera vez, si es "registro" entonces es porque el usuario
  /// inicio sesion con redes sociales y aun no a verificado ni ingresado un
  /// numero
  final String? modo;

  @override
  State<VerificacionTwilioWidget> createState() =>
      _VerificacionTwilioWidgetState();
}

class _VerificacionTwilioWidgetState extends State<VerificacionTwilioWidget> {
  late VerificacionTwilioModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => VerificacionTwilioModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      FFAppState().telefono = TelefonoStruct(
        bandera: currentUserDocument?.telefono.bandera != null &&
                currentUserDocument?.telefono.bandera != ''
            ? currentUserDocument?.telefono.bandera
            : FFAppConstants.BanderaInicial,
        lada: currentUserDocument?.telefono.lada != null &&
                currentUserDocument?.telefono.lada != ''
            ? currentUserDocument?.telefono.lada
            : FFAppConstants.ladaInicial,
        pais: currentUserDocument?.telefono.pais != null &&
                currentUserDocument?.telefono.pais != ''
            ? currentUserDocument?.telefono.pais
            : FFAppConstants.paisInicial,
      );
      safeSetState(() {});
    });

    _model.telefonoTextController ??= TextEditingController(
        text: widget.modo == 'registro'
            ? ''
            : currentUserDocument?.telefono.telefonoSinLada);
    _model.telefonoFocusNode ??= FocusNode();

    _model.telefonoMask = MaskTextInputFormatter(mask: '#############');
    _model.pinCodeFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      width: double.infinity,
      height: double.infinity,
      child: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: _model.pageViewController ??=
            PageController(initialPage: 0),
        scrollDirection: Axis.horizontal,
        children: [
          Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 100.0,
                height: MediaQuery.sizeOf(context).height * 1.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).fondosPrincipales,
                  borderRadius: BorderRadius.only(),
                ),
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 45.0, 20.0, 15.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          FlutterFlowIconButton(
                            borderRadius: 999.0,
                            buttonSize: 40.0,
                            fillColor: FlutterFlowTheme.of(context)
                                .colorBotonesSecundarios,
                            icon: Icon(
                              Icons.chevron_left_sharp,
                              color: FlutterFlowTheme.of(context)
                                  .textosSecundarios,
                              size: 24.0,
                            ),
                            onPressed: () async {
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      ),
                      Divider(
                        height: 30.0,
                        thickness: 1.0,
                        color: FlutterFlowTheme.of(context)
                            .colorBotonesSecundarios,
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
                        child: Text(
                          () {
                            if (widget.modo == 'verificación') {
                              return FFLocalizations.of(context)
                                  .getVariableText(
                                esText: 'Verifica tu número',
                                enText: 'Verify your number',
                              );
                            } else if (widget.modo == 'registro') {
                              return FFLocalizations.of(context)
                                  .getVariableText(
                                esText: 'Registra tu número',
                                enText: 'Register your number',
                              );
                            } else {
                              return FFLocalizations.of(context)
                                  .getVariableText(
                                esText: '¿Cambiar el número?',
                                enText: 'Change number?',
                              );
                            }
                          }(),
                          textAlign: TextAlign.start,
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                font: GoogleFonts.inter(
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).textoPlaca,
                                fontSize: 24.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                        child: Text(
                          () {
                            if (widget.modo == 'verificación') {
                              return FFLocalizations.of(context)
                                  .getVariableText(
                                esText:
                                    'Verifica tu número para confirmar tu identidad y mantener tu cuenta activa',
                                enText:
                                    'Verify your number to confirm your identity and keep your account active.',
                              );
                            } else if (widget.modo == 'registro') {
                              return FFLocalizations.of(context)
                                  .getVariableText(
                                esText:
                                    'Para poder que el conductor te contacte durante el servicio registra tu número',
                                enText:
                                    'In order for the driver to contact you during the service, register your number.',
                              );
                            } else {
                              return FFLocalizations.of(context)
                                  .getVariableText(
                                esText:
                                    'Ingresa el nuevo número con el cual el conductor podrá contactarte',
                                enText:
                                    'Enter the new number with which the driver can contact you',
                              );
                            }
                          }(),
                          textAlign: TextAlign.start,
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.normal,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .textosSecundarios,
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 35.0, 0.0, 0.0),
                        child: Container(
                          width: 100.0,
                          height: 59.1,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .colorBotonesSecundarios,
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Container(
                                width: 65.1,
                                height: 58.7,
                                decoration: BoxDecoration(),
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    await showModalBottomSheet(
                                      isScrollControlled: true,
                                      backgroundColor: Colors.transparent,
                                      context: context,
                                      builder: (context) {
                                        return Padding(
                                          padding:
                                              MediaQuery.viewInsetsOf(context),
                                          child: BanderaWidget(),
                                        );
                                      },
                                    ).then((value) => safeSetState(() {}));
                                  },
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            5.0, 0.0, 0.0, 0.0),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(2.0),
                                          child: Image.network(
                                            valueOrDefault<String>(
                                              FFAppState().telefono.bandera,
                                              'https://flagcdn.com/w80/co.png',
                                            ),
                                            width: 28.1,
                                            height: 20.95,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            2.0, 0.0, 0.0, 0.0),
                                        child: Icon(
                                          Icons.arrow_drop_down_sharp,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          size: 15.0,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Expanded(
                                child: AuthUserStreamWidget(
                                  builder: (context) => Container(
                                    width: double.infinity,
                                    child: TextFormField(
                                      controller: _model.telefonoTextController,
                                      focusNode: _model.telefonoFocusNode,
                                      autofocus: false,
                                      autofillHints: [
                                        AutofillHints.telephoneNumber
                                      ],
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        labelText:
                                            FFLocalizations.of(context).getText(
                                          '5u0znu9j' /* Número de teléfono */,
                                        ),
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelLarge
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelLarge
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelLarge
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelLarge
                                                      .fontStyle,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFFFDDCF),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFFFDDCF),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .colorBotonesSecundarios,
                                        contentPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                15.0, 25.0, 0.0, 25.0),
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyLarge
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyLarge
                                                      .fontStyle,
                                            ),
                                            fontSize: 14.0,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyLarge
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyLarge
                                                    .fontStyle,
                                          ),
                                      keyboardType: TextInputType.number,
                                      validator: _model
                                          .telefonoTextControllerValidator
                                          .asValidator(context),
                                      inputFormatters: [_model.telefonoMask],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: FFButtonWidget(
                                onPressed: () async {
                                  var _shouldSetState = false;
                                  if (_model.telefonoTextController.text !=
                                          '') {
                                    if (getRemoteConfigBool(
                                        'verificacionConTwilio')) {
                                      _model.envioCodigo =
                                          await actions.sendTwilioVerifyOtp(
                                        '${FFAppState().telefono.lada}${_model.telefonoTextController.text}',
                                        getRemoteConfigString(
                                            'accountSid_Twilio'),
                                        getRemoteConfigString(
                                            'authToken_Twilio'),
                                        getRemoteConfigString(
                                            'serviceSid_Twilio'),
                                      );
                                      _shouldSetState = true;
                                      if (_model.envioCodigo!) {
                                        safeSetState(() {
                                          _model.pinCodeController?.clear();
                                        });
                                        await _model.pageViewController
                                            ?.nextPage(
                                          duration: Duration(milliseconds: 300),
                                          curve: Curves.ease,
                                        );
                                      } else {
                                        await showDialog(
                                          context: context,
                                          builder: (alertDialogContext) {
                                            return AlertDialog(
                                              content: Text(
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                esText:
                                                    'Ocurrió un error, Verifica que el número de teléfono lo hayas ingresado correctamente',
                                                enText:
                                                    'An error occurred. Please check that you entered the phone number correctly.',
                                              )),
                                              actions: [
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.pop(
                                                          alertDialogContext),
                                                  child: Text(
                                                      FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                    esText: 'Revisar',
                                                    enText: 'Review',
                                                  )),
                                                ),
                                              ],
                                            );
                                          },
                                        );
                                      }
                                    } else {
                                      await currentUserReference!
                                          .update(createUsersRecordData(
                                        phoneNumber:
                                            '${FFAppState().telefono.lada}${_model.telefonoTextController.text}',
                                        telefono: createTelefonoStruct(
                                          bandera:
                                              FFAppState().telefono.bandera,
                                          lada: FFAppState().telefono.lada,
                                          pais: FFAppState().telefono.pais,
                                          verificado: true,
                                          telefonoSinLada: _model
                                              .telefonoTextController.text,
                                          clearUnsetFields: false,
                                        ),
                                      ));
                                      Navigator.pop(context);
                                      if (_shouldSetState) safeSetState(() {});
                                      return;
                                    }
                                  } else {
                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  }

                                  if (_shouldSetState) safeSetState(() {});
                                },
                                text:
                                    getRemoteConfigBool('verificacionConTwilio')
                                        ? FFLocalizations.of(context)
                                            .getVariableText(
                                            esText: 'Continuar',
                                            enText: 'Continue',
                                          )
                                        : FFLocalizations.of(context)
                                            .getVariableText(
                                            esText: 'Actualizar y guardar',
                                            enText: 'Update and save',
                                          ),
                                options: FFButtonOptions(
                                  height: 55.1,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 0.0, 16.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: valueOrDefault<Color>(
                                    _model.telefonoTextController
                                                    .text !=
                                                ''
                                        ? FlutterFlowTheme.of(context).primary
                                        : Color(0xFFF5F5F5),
                                    FlutterFlowTheme.of(context).primary,
                                  ),
                                  textStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        font: GoogleFonts.interTight(
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                        color: _model.telefonoTextController
                                                        .text !=
                                                    ''
                                            ? FlutterFlowTheme.of(context)
                                                .textos
                                            : Color(0xFFC1C5CC),
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(12.0),
                                  hoverColor: valueOrDefault<Color>(
                                    _model.telefonoTextController
                                                    .text !=
                                                ''
                                        ? FlutterFlowTheme.of(context)
                                            .botonesPresionado
                                        : Color(0xFFD5D5D5),
                                    FlutterFlowTheme.of(context).primary,
                                  ),
                                  hoverTextColor: valueOrDefault<Color>(
                                    _model.telefonoTextController
                                                    .text !=
                                                ''
                                        ? FlutterFlowTheme.of(context).textos
                                        : Color(0xFFC1C5CC),
                                    FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 100.0,
                height: MediaQuery.sizeOf(context).height * 1.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).fondosPrincipales,
                  borderRadius: BorderRadius.only(),
                ),
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 35.0, 20.0, 15.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          FlutterFlowIconButton(
                            borderRadius: 999.0,
                            buttonSize: 40.0,
                            fillColor: FlutterFlowTheme.of(context)
                                .colorBotonesSecundarios,
                            icon: Icon(
                              Icons.chevron_left_sharp,
                              color: FlutterFlowTheme.of(context)
                                  .textosSecundarios,
                              size: 24.0,
                            ),
                            onPressed: () async {
                              await _model.pageViewController?.previousPage(
                                duration: Duration(milliseconds: 300),
                                curve: Curves.ease,
                              );
                            },
                          ),
                        ],
                      ),
                      Divider(
                        height: 30.0,
                        thickness: 1.0,
                        color:
                            FlutterFlowTheme.of(context).botonesOpcionesViaje,
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
                        child: Text(
                          FFLocalizations.of(context).getText(
                            '7vu4c36b' /* Ingresar el código */,
                          ),
                          textAlign: TextAlign.start,
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                font: GoogleFonts.inter(
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).textoPlaca,
                                fontSize: 24.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                        child: Text(
                          '${FFLocalizations.of(context).getVariableText(
                            esText: 'Te enviamos un código de verificación a ',
                            enText: 'We sent you a verification code to ',
                          )}${FFAppState().telefono.lada} ${_model.telefonoTextController.text}',
                          textAlign: TextAlign.start,
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                font: GoogleFonts.inter(
                                  fontWeight: FontWeight.normal,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).textoPlaca,
                                fontSize: 16.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 50.0, 0.0, 0.0),
                        child: PinCodeTextField(
                          autoDisposeControllers: false,
                          appContext: context,
                          length: 4,
                          textStyle: FlutterFlowTheme.of(context)
                              .bodyLarge
                              .override(
                                font: GoogleFonts.inter(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyLarge
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyLarge
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).primaryText,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyLarge
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyLarge
                                    .fontStyle,
                              ),
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          enableActiveFill: false,
                          autoFocus: true,
                          focusNode: _model.pinCodeFocusNode,
                          enablePinAutofill: true,
                          errorTextSpace: 16.0,
                          showCursor: true,
                          cursorColor: Color(0xFF0876FF),
                          obscureText: false,
                          hintCharacter: '●',
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          pinTheme: PinTheme(
                            fieldHeight: 44.0,
                            fieldWidth: 44.0,
                            borderWidth: 2.0,
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(12.0),
                              bottomRight: Radius.circular(12.0),
                              topLeft: Radius.circular(12.0),
                              topRight: Radius.circular(12.0),
                            ),
                            shape: PinCodeFieldShape.circle,
                            activeColor: FlutterFlowTheme.of(context).codigoSMS,
                            inactiveColor:
                                FlutterFlowTheme.of(context).codigoSMS,
                            selectedColor:
                                FlutterFlowTheme.of(context).codigoSMS,
                          ),
                          controller: _model.pinCodeController,
                          onChanged: (_) {},
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          validator: _model.pinCodeControllerValidator
                              .asValidator(context),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: FFButtonWidget(
                                onPressed: () async {
                                  var _shouldSetState = false;
                                  _model.resultadoCodigo =
                                      await actions.verifyTwilioVerifyOtp(
                                    '${FFAppState().telefono.lada}${_model.telefonoTextController.text}',
                                    _model.pinCodeController!.text,
                                    getRemoteConfigString('accountSid_Twilio'),
                                    getRemoteConfigString('authToken_Twilio'),
                                    getRemoteConfigString('serviceSid_Twilio'),
                                  );
                                  _shouldSetState = true;
                                  if (_model.resultadoCodigo!) {
                                    await currentUserReference!
                                        .update(createUsersRecordData(
                                      phoneNumber:
                                          '${FFAppState().telefono.lada}${_model.telefonoTextController.text}',
                                      telefono: createTelefonoStruct(
                                        bandera: FFAppState().telefono.bandera,
                                        lada: FFAppState().telefono.lada,
                                        pais: FFAppState().telefono.pais,
                                        verificado: true,
                                        telefonoSinLada:
                                            _model.telefonoTextController.text,
                                        clearUnsetFields: false,
                                      ),
                                    ));
                                    Navigator.pop(context);
                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  } else {
                                    await showDialog(
                                      context: context,
                                      builder: (alertDialogContext) {
                                        return AlertDialog(
                                          content: Text(
                                              FFLocalizations.of(context)
                                                  .getVariableText(
                                            esText: 'Código incorrecto',
                                            enText: 'Incorrect code',
                                          )),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.pop(
                                                  alertDialogContext),
                                              child: Text(
                                                  FFLocalizations.of(context)
                                                      .getVariableText(
                                                esText: 'Reintentar',
                                                enText: 'Retry',
                                              )),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  }

                                  if (_shouldSetState) safeSetState(() {});
                                },
                                text: FFLocalizations.of(context).getText(
                                  'xdn54396' /* Confirmar código */,
                                ),
                                options: FFButtonOptions(
                                  height: 55.1,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 0.0, 16.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: FlutterFlowTheme.of(context)
                                      .colorBotonesSinPresionar,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        font: GoogleFonts.interTight(
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                        color:
                                            FlutterFlowTheme.of(context).textos,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(12.0),
                                  hoverColor: FlutterFlowTheme.of(context)
                                      .botonesPresionado,
                                  hoverTextColor:
                                      FlutterFlowTheme.of(context).textos,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
