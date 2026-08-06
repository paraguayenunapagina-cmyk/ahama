import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'cancelar_viaje_model.dart';
export 'cancelar_viaje_model.dart';

class CancelarViajeWidget extends StatefulWidget {
  const CancelarViajeWidget({
    super.key,
    required this.servicio,
  });

  final ServiciosRecord? servicio;

  @override
  State<CancelarViajeWidget> createState() => _CancelarViajeWidgetState();
}

class _CancelarViajeWidgetState extends State<CancelarViajeWidget> {
  late CancelarViajeModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CancelarViajeModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Container(
        width: () {
          if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
            return 1000.0;
          } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
            return 860.0;
          } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
            return 860.0;
          } else {
            return 860.0;
          }
        }(),
        height: double.infinity,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).fondosPrincipales,
          boxShadow: [
            BoxShadow(
              blurRadius: () {
                if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                  return 0.0;
                } else if (MediaQuery.sizeOf(context).width <
                    kBreakpointMedium) {
                  return 4.0;
                } else if (MediaQuery.sizeOf(context).width <
                    kBreakpointLarge) {
                  return 4.0;
                } else {
                  return 4.0;
                }
              }(),
              color: Color(0x2E000000),
              offset: Offset(
                0.0,
                () {
                  if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                    return 0.0;
                  } else if (MediaQuery.sizeOf(context).width <
                      kBreakpointMedium) {
                    return 2.0;
                  } else if (MediaQuery.sizeOf(context).width <
                      kBreakpointLarge) {
                    return 2.0;
                  } else {
                    return 2.0;
                  }
                }(),
              ),
            )
          ],
          borderRadius: BorderRadius.circular(valueOrDefault<double>(
            () {
              if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                return 0.0;
              } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                return 12.0;
              } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                return 12.0;
              } else {
                return 12.0;
              }
            }(),
            0.0,
          )),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                    valueOrDefault<double>(
                      () {
                        if (MediaQuery.sizeOf(context).width <
                            kBreakpointSmall) {
                          return 20.0;
                        } else if (MediaQuery.sizeOf(context).width <
                            kBreakpointMedium) {
                          return 30.0;
                        } else if (MediaQuery.sizeOf(context).width <
                            kBreakpointLarge) {
                          return 30.0;
                        } else {
                          return 30.0;
                        }
                      }(),
                      0.0,
                    ),
                    45.0,
                    valueOrDefault<double>(
                      () {
                        if (MediaQuery.sizeOf(context).width <
                            kBreakpointSmall) {
                          return 20.0;
                        } else if (MediaQuery.sizeOf(context).width <
                            kBreakpointMedium) {
                          return 30.0;
                        } else if (MediaQuery.sizeOf(context).width <
                            kBreakpointLarge) {
                          return 30.0;
                        } else {
                          return 30.0;
                        }
                      }(),
                      0.0,
                    ),
                    0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 10.0, 0.0),
                          child: FlutterFlowIconButton(
                            borderRadius: 9000.0,
                            buttonSize: 40.0,
                            fillColor: FlutterFlowTheme.of(context)
                                .colorBotonesSecundarios,
                            icon: Icon(
                              Icons.chevron_left_rounded,
                              color: FlutterFlowTheme.of(context)
                                  .textosSecundarios,
                              size: 24.0,
                            ),
                            onPressed: () async {
                              Navigator.pop(context);
                            },
                          ),
                        ),
                        Expanded(
                          child: Text(
                            FFLocalizations.of(context).getText(
                              'gzorirpt' /* Motivo de cancelación */,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .headlineMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineMedium
                                        .fontStyle,
                                  ),
                                  color:
                                      FlutterFlowTheme.of(context).textoPlaca,
                                  fontSize: () {
                                    if (MediaQuery.sizeOf(context).width <
                                        kBreakpointSmall) {
                                      return 17.0;
                                    } else if (MediaQuery.sizeOf(context)
                                            .width <
                                        kBreakpointMedium) {
                                      return 17.0;
                                    } else if (MediaQuery.sizeOf(context)
                                            .width <
                                        kBreakpointLarge) {
                                      return 17.0;
                                    } else {
                                      return 17.0;
                                    }
                                  }(),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .fontStyle,
                                ),
                          ),
                        ),
                      ],
                    ),
                    Expanded(
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 16.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Divider(
                              height: 45.0,
                              thickness: 1.0,
                              color: FlutterFlowTheme.of(context)
                                  .colorBotonesSecundarios,
                            ),
                            Form(
                              key: _model.formKey2,
                              autovalidateMode: AutovalidateMode.disabled,
                              child: Visibility(
                                visible: currentUserReference ==
                                    widget.servicio?.serviceInfo.idUsuario,
                                child: FlutterFlowDropDown<String>(
                                  controller: _model.pasajeroValueController ??=
                                      FormFieldController<String>(null),
                                  options: [
                                    FFLocalizations.of(context).getText(
                                      'zzdbgbql' /* Cambié de planes */,
                                    ),
                                    FFLocalizations.of(context).getText(
                                      'zbg9r70f' /* Encontré otro medio de transpo... */,
                                    ),
                                    FFLocalizations.of(context).getText(
                                      'qv7aqzmx' /* El conductor tardó demasiado */,
                                    ),
                                    FFLocalizations.of(context).getText(
                                      'pjyzhslw' /* La dirección de recogida estab... */,
                                    ),
                                    FFLocalizations.of(context).getText(
                                      '0vtaulbt' /* Emergencia personal */,
                                    )
                                  ],
                                  onChanged: (val) => safeSetState(
                                      () => _model.pasajeroValue = val),
                                  width: 200.0,
                                  height: 62.3,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  hintText: FFLocalizations.of(context).getText(
                                    'b5mtepts' /* Selecciona una opción */,
                                  ),
                                  icon: Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    size: 24.0,
                                  ),
                                  fillColor:
                                      FlutterFlowTheme.of(context).fondosFields,
                                  elevation: 2.0,
                                  borderColor: Colors.transparent,
                                  borderWidth: 0.0,
                                  borderRadius: 8.0,
                                  margin: EdgeInsetsDirectional.fromSTEB(
                                      12.0, 0.0, 12.0, 0.0),
                                  hidesUnderline: true,
                                  isOverButton: false,
                                  isSearchable: false,
                                  isMultiSelect: false,
                                ),
                              ),
                            ),
                            Form(
                              key: _model.formKey1,
                              autovalidateMode: AutovalidateMode.disabled,
                              child: Visibility(
                                visible: currentUserReference ==
                                    widget.servicio?.idconductor,
                                child: FlutterFlowDropDown<String>(
                                  controller:
                                      _model.conductorValueController ??=
                                          FormFieldController<String>(null),
                                  options: [
                                    FFLocalizations.of(context).getText(
                                      '6y3q7h9z' /* El pasajero no responde llamad... */,
                                    ),
                                    FFLocalizations.of(context).getText(
                                      'pe0iadak' /* Ubicación de recogida inaccesi... */,
                                    ),
                                    FFLocalizations.of(context).getText(
                                      '6sgzuxt6' /* Ruta solicitada es insegura */,
                                    ),
                                    FFLocalizations.of(context).getText(
                                      '7dkxthwg' /* Solicitud de equipaje extra no... */,
                                    ),
                                    FFLocalizations.of(context).getText(
                                      '85b99hq1' /* Problema mecánico o emergencia */,
                                    )
                                  ],
                                  onChanged: (val) => safeSetState(
                                      () => _model.conductorValue = val),
                                  width: 200.0,
                                  height: 62.3,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  hintText: FFLocalizations.of(context).getText(
                                    'dgjcvlzw' /* Selecciona una opción */,
                                  ),
                                  icon: Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    size: 24.0,
                                  ),
                                  fillColor:
                                      FlutterFlowTheme.of(context).fondosFields,
                                  elevation: 2.0,
                                  borderColor: Colors.transparent,
                                  borderWidth: 0.0,
                                  borderRadius: 8.0,
                                  margin: EdgeInsetsDirectional.fromSTEB(
                                      12.0, 0.0, 12.0, 0.0),
                                  hidesUnderline: true,
                                  isOverButton: false,
                                  isSearchable: false,
                                  isMultiSelect: false,
                                ),
                              ),
                            ),
                            if (currentUserReference ==
                                    widget.servicio?.idconductor
                                ? (_model.conductorValue != null &&
                                        _model.conductorValue != ''
                                    ? true
                                    : false)
                                : (_model.pasajeroValue != null &&
                                        _model.pasajeroValue != ''
                                    ? true
                                    : false))
                              Align(
                                alignment: AlignmentDirectional(0.0, 0.0),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 17.0, 0.0, 0.0),
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      if (currentUserReference ==
                                          widget.servicio?.idconductor) {
                                        if (_model.formKey1.currentState ==
                                                null ||
                                            !_model.formKey1.currentState!
                                                .validate()) {
                                          return;
                                        }
                                        if (_model.conductorValue == null) {
                                          return;
                                        }
                                        await actions.sendOneSignalNotification(
                                          getRemoteConfigString(
                                              'oneSignalAppId'),
                                          getRemoteConfigString(
                                              'restApiKeyOneSignal'),
                                          getRemoteConfigString(
                                              'IdChannelOneSignal'),
                                          widget.servicio?.serviceInfo
                                                      .tipoServicio ==
                                                  'express'
                                              ? FFLocalizations.of(context)
                                                  .getVariableText(
                                                  esText: 'Viaje cancelado',
                                                  enText: 'Trip canceled',
                                                )
                                              : FFLocalizations.of(context)
                                                  .getVariableText(
                                                  esText: 'Envío cancelado',
                                                  enText: 'Shipment canceled',
                                                ),
                                          widget.servicio?.serviceInfo
                                                      .tipoServicio ==
                                                  'express'
                                              ? FFLocalizations.of(context)
                                                  .getVariableText(
                                                  esText:
                                                      'El conductor ha cancelado el servicio',
                                                  enText:
                                                      'The driver has cancelled the service',
                                                )
                                              : FFLocalizations.of(context)
                                                  .getVariableText(
                                                  esText:
                                                      'El mensajero ha cancelado el envío',
                                                  enText:
                                                      'The courier has canceled the shipment',
                                                ),
                                          widget.servicio!.serviceInfo
                                              .idUsuario!.id,
                                          'usuario',
                                          'notificacionnormal.wav',
                                          'unSoloUsuario',
                                        );
                                        await actions
                                            .cancelarServicioTransporte(
                                          widget.servicio,
                                          _model.conductorValue!,
                                          currentUserReference!,
                                          'conductor',
                                        );
                                        safeSetState(() {
                                          _model.conductorValueController
                                              ?.reset();
                                          _model.conductorValue = null;
                                        });

                                        context.goNamed(
                                          ConectadoWidget.routeName,
                                          extra: <String, dynamic>{
                                            '__transition_info__':
                                                TransitionInfo(
                                              hasTransition: true,
                                              transitionType:
                                                  PageTransitionType.fade,
                                            ),
                                          },
                                        );

                                        return;
                                      } else {
                                        if (_model.formKey2.currentState ==
                                                null ||
                                            !_model.formKey2.currentState!
                                                .validate()) {
                                          return;
                                        }
                                        if (_model.pasajeroValue == null) {
                                          return;
                                        }
                                        await actions.sendOneSignalNotification(
                                          getRemoteConfigString(
                                              'oneSignalAppId'),
                                          getRemoteConfigString(
                                              'restApiKeyOneSignal'),
                                          getRemoteConfigString(
                                              'IdChannelOneSignal'),
                                          widget.servicio?.serviceInfo
                                                      .tipoServicio ==
                                                  'express'
                                              ? FFLocalizations.of(context)
                                                  .getVariableText(
                                                  esText: 'Viaje cancelado',
                                                  enText: 'Trip canceled',
                                                )
                                              : FFLocalizations.of(context)
                                                  .getVariableText(
                                                  esText: 'Envío cancelado',
                                                  enText: 'Shipment canceled',
                                                ),
                                          widget.servicio?.serviceInfo
                                                      .tipoServicio ==
                                                  'express'
                                              ? FFLocalizations.of(context)
                                                  .getVariableText(
                                                  esText:
                                                      'El pasajero ha cancelado el servicio',
                                                  enText:
                                                      'The passenger has cancelled the service',
                                                )
                                              : FFLocalizations.of(context)
                                                  .getVariableText(
                                                  esText:
                                                      'El pasajero ha cancelado el envío',
                                                  enText:
                                                      'The passenger has canceled the shipment',
                                                ),
                                          widget.servicio!.idconductor!.id,
                                          'usuario',
                                          'notificacionnormal.wav',
                                          'unSoloUsuario',
                                        );
                                        await actions
                                            .cancelarServicioTransporte(
                                          widget.servicio,
                                          _model.pasajeroValue!,
                                          currentUserReference!,
                                          'pasajero',
                                        );
                                        safeSetState(() {
                                          _model.pasajeroValueController
                                              ?.reset();
                                          _model.pasajeroValue = null;
                                        });

                                        context.goNamed(
                                          RedirigirWidget.routeName,
                                          extra: <String, dynamic>{
                                            '__transition_info__':
                                                TransitionInfo(
                                              hasTransition: true,
                                              transitionType:
                                                  PageTransitionType.fade,
                                            ),
                                          },
                                        );

                                        return;
                                      }
                                    },
                                    text: FFLocalizations.of(context).getText(
                                      '9afer66t' /* Confirmar */,
                                    ),
                                    options: FFButtonOptions(
                                      width: double.infinity,
                                      height: 56.8,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color: FlutterFlowTheme.of(context)
                                          .fondosPrincipales,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            font: GoogleFonts.interTight(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                      elevation: 0.0,
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                      hoverColor:
                                          FlutterFlowTheme.of(context).error,
                                      hoverTextColor:
                                          FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ].divide(SizedBox(width: 16.0)),
        ),
      ),
    );
  }
}
