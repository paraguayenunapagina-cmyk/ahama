import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'mensajes_predeterminados_model.dart';
export 'mensajes_predeterminados_model.dart';

class MensajesPredeterminadosWidget extends StatefulWidget {
  const MensajesPredeterminadosWidget({
    super.key,
    required this.servicio,
  });

  final ServiciosRecord? servicio;

  @override
  State<MensajesPredeterminadosWidget> createState() =>
      _MensajesPredeterminadosWidgetState();
}

class _MensajesPredeterminadosWidgetState
    extends State<MensajesPredeterminadosWidget> {
  late MensajesPredeterminadosModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MensajesPredeterminadosModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).fondosPrincipales,
        boxShadow: [
          BoxShadow(
            blurRadius: () {
              if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                return 0.0;
              } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                return 4.0;
              } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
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
      child: Visibility(
        visible: valueOrDefault(currentUserDocument?.role, '') != 'admin',
        child: AuthUserStreamWidget(
          builder: (context) => Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                      0.0,
                      valueOrDefault<double>(
                        () {
                          if (MediaQuery.sizeOf(context).width <
                              kBreakpointSmall) {
                            return 30.0;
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
                      0.0,
                      20.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (widget.servicio?.idconductor?.id ==
                              currentUserReference?.id
                          ? true
                          : false)
                        FlutterFlowChoiceChips(
                          options: [
                            ChipData(widget
                                        .servicio?.serviceInfo.tipoServicio ==
                                    'express'
                                ? FFLocalizations.of(context).getVariableText(
                                    esText: 'Hola, estoy en camino',
                                    enText: 'Hello, I\'m on my way.',
                                  )
                                : FFLocalizations.of(context).getVariableText(
                                    esText:
                                        'Hola, estoy en camino a recoger el paquete',
                                    enText:
                                        'Hi, I\'m on my way to pick up the package.',
                                  )),
                            ChipData(widget
                                        .servicio?.serviceInfo.tipoServicio ==
                                    'express'
                                ? FFLocalizations.of(context).getVariableText(
                                    esText: 'Hola, ¡llegue!',
                                    enText: 'Hello, I\'m here!',
                                  )
                                : FFLocalizations.of(context).getVariableText(
                                    esText: 'Hola, ya llegué por el paquete',
                                    enText: 'Hello, the package has arrived.',
                                  )),
                            ChipData(widget
                                        .servicio?.serviceInfo.tipoServicio ==
                                    'express'
                                ? FFLocalizations.of(context).getVariableText(
                                    esText: '¿Dónde estás?',
                                    enText: 'Where are you?',
                                  )
                                : FFLocalizations.of(context).getVariableText(
                                    esText: '¿Dónde está el paquete?',
                                    enText: 'Where is the package?',
                                  )),
                            ChipData(widget
                                        .servicio?.serviceInfo.tipoServicio ==
                                    'express'
                                ? FFLocalizations.of(context).getVariableText(
                                    esText: 'No encuentro tu ubicación',
                                    enText: 'I can\'t find your location',
                                  )
                                : FFLocalizations.of(context).getVariableText(
                                    esText:
                                        'No encuentro la dirección del paquete',
                                    enText: 'I can\'t find the package address',
                                  ))
                          ],
                          onChanged: (val) async {
                            safeSetState(() =>
                                _model.choiceChips1Value = val?.firstOrNull);
                            await widget.servicio!.reference.update({
                              ...mapToFirestore(
                                {
                                  'chat': FieldValue.arrayUnion([
                                    getChatFirestoreData(
                                      createChatStruct(
                                        id: currentUserUid,
                                        mensaje: _model.choiceChips1Value,
                                        time: getCurrentTimestamp,
                                        tipo: widget.servicio?.serviceInfo
                                                    .idUsuario ==
                                                currentUserReference
                                            ? 'usuario'
                                            : 'conductor',
                                        clearUnsetFields: false,
                                      ),
                                      true,
                                    )
                                  ]),
                                },
                              ),
                            });
                            await actions.sendOneSignalNotification(
                              getRemoteConfigString('oneSignalAppId'),
                              getRemoteConfigString('restApiKeyOneSignal'),
                              getRemoteConfigString('IdChannelOneSignal'),
                              widget.servicio?.serviceInfo.idUsuario ==
                                      currentUserReference
                                  ? 'Nuevo mensaje del pasajero'
                                  : 'Nuevo mensaje del conductor',
                              _model.choiceChips1Value!,
                              widget.servicio?.serviceInfo.idUsuario ==
                                      currentUserReference
                                  ? widget.servicio!.idconductor!.id
                                  : widget.servicio!.serviceInfo.idUsuario!.id,
                              'usuario',
                              'notificacionnormal.wav',
                              'unSoloUsuario',
                            );
                          },
                          selectedChipStyle: ChipStyle(
                            backgroundColor:
                                FlutterFlowTheme.of(context).fondosPrincipales,
                            textStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                            iconColor: FlutterFlowTheme.of(context).info,
                            iconSize: 16.0,
                            labelPadding: EdgeInsetsDirectional.fromSTEB(
                                6.0, 5.0, 6.0, 5.0),
                            elevation: 0.0,
                            borderColor: FlutterFlowTheme.of(context)
                                .conectarydesconectar,
                            borderWidth: 1.5,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(24.0),
                              topRight: Radius.circular(24.0),
                              bottomLeft: Radius.circular(24.0),
                            ),
                          ),
                          unselectedChipStyle: ChipStyle(
                            backgroundColor:
                                FlutterFlowTheme.of(context).fondosPrincipales,
                            textStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .textosSecundarios,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                            iconColor:
                                FlutterFlowTheme.of(context).textosSecundarios,
                            iconSize: 16.0,
                            labelPadding: EdgeInsetsDirectional.fromSTEB(
                                6.0, 5.0, 6.0, 5.0),
                            elevation: 0.0,
                            borderColor: FlutterFlowTheme.of(context)
                                .conectarydesconectar,
                            borderWidth: 1.5,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(24.0),
                              topRight: Radius.circular(24.0),
                              bottomLeft: Radius.circular(24.0),
                            ),
                          ),
                          chipSpacing: 8.0,
                          rowSpacing: 8.0,
                          multiselect: false,
                          alignment: WrapAlignment.end,
                          controller: _model.choiceChips1ValueController ??=
                              FormFieldController<List<String>>(
                            [],
                          ),
                          wrapped: true,
                        ),
                      if (widget.servicio?.idconductor?.id ==
                              currentUserReference?.id
                          ? false
                          : true)
                        FlutterFlowChoiceChips(
                          options: [
                            ChipData(widget
                                        .servicio?.serviceInfo.tipoServicio ==
                                    'express'
                                ? FFLocalizations.of(context).getVariableText(
                                    esText: 'Hola, te estoy esperando',
                                    enText: 'Hello, I\'m waiting for you.',
                                  )
                                : FFLocalizations.of(context).getVariableText(
                                    esText:
                                        'Hola, estoy esperando para entregarte',
                                    enText:
                                        'Hello, I\'m waiting to deliver to you.',
                                  )),
                            ChipData(FFLocalizations.of(context).getText(
                              'kp0ub5i6' /* ¿Cuánto tardas? */,
                            )),
                            ChipData(FFLocalizations.of(context).getText(
                              '7b49ugb6' /* ¿Dónde estás? */,
                            )),
                            ChipData(FFLocalizations.of(context).getText(
                              'qp288mcc' /* No te veo */,
                            )),
                            ChipData(FFLocalizations.of(context).getText(
                              'e6lyyus3' /* Hola */,
                            ))
                          ],
                          onChanged: (val) async {
                            safeSetState(() =>
                                _model.choiceChips2Value = val?.firstOrNull);
                            await widget.servicio!.reference.update({
                              ...mapToFirestore(
                                {
                                  'chat': FieldValue.arrayUnion([
                                    getChatFirestoreData(
                                      createChatStruct(
                                        id: currentUserUid,
                                        mensaje: _model.choiceChips2Value,
                                        time: getCurrentTimestamp,
                                        tipo: widget.servicio?.serviceInfo
                                                    .idUsuario ==
                                                currentUserReference
                                            ? 'usuario'
                                            : 'conductor',
                                        clearUnsetFields: false,
                                      ),
                                      true,
                                    )
                                  ]),
                                },
                              ),
                            });
                            await actions.sendOneSignalNotification(
                              getRemoteConfigString('oneSignalAppId'),
                              getRemoteConfigString('restApiKeyOneSignal'),
                              getRemoteConfigString('IdChannelOneSignal'),
                              widget.servicio?.serviceInfo.idUsuario ==
                                      currentUserReference
                                  ? 'Nuevo mensaje del pasajero'
                                  : 'Nuevo mensaje del conductor',
                              _model.choiceChips2Value!,
                              widget.servicio?.serviceInfo.idUsuario ==
                                      currentUserReference
                                  ? widget.servicio!.idconductor!.id
                                  : widget.servicio!.serviceInfo.idUsuario!.id,
                              'usuario',
                              'notificacionnormal.wav',
                              'unSoloUsuario',
                            );
                          },
                          selectedChipStyle: ChipStyle(
                            backgroundColor:
                                FlutterFlowTheme.of(context).fondosPrincipales,
                            textStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                            iconColor: FlutterFlowTheme.of(context).info,
                            iconSize: 16.0,
                            labelPadding: EdgeInsetsDirectional.fromSTEB(
                                6.0, 5.0, 6.0, 5.0),
                            elevation: 0.0,
                            borderColor: FlutterFlowTheme.of(context)
                                .conectarydesconectar,
                            borderWidth: 1.5,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(24.0),
                              topRight: Radius.circular(24.0),
                              bottomLeft: Radius.circular(24.0),
                            ),
                          ),
                          unselectedChipStyle: ChipStyle(
                            backgroundColor:
                                FlutterFlowTheme.of(context).fondosPrincipales,
                            textStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .textosSecundarios,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                            iconColor:
                                FlutterFlowTheme.of(context).textosSecundarios,
                            iconSize: 16.0,
                            labelPadding: EdgeInsetsDirectional.fromSTEB(
                                6.0, 5.0, 6.0, 5.0),
                            elevation: 0.0,
                            borderColor: FlutterFlowTheme.of(context)
                                .conectarydesconectar,
                            borderWidth: 1.5,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(24.0),
                              topRight: Radius.circular(24.0),
                              bottomLeft: Radius.circular(24.0),
                            ),
                          ),
                          chipSpacing: 8.0,
                          rowSpacing: 8.0,
                          multiselect: false,
                          alignment: WrapAlignment.end,
                          controller: _model.choiceChips2ValueController ??=
                              FormFieldController<List<String>>(
                            [],
                          ),
                          wrapped: true,
                        ),
                    ],
                  ),
                ),
              ),
            ].divide(SizedBox(width: 16.0)),
          ),
        ),
      ),
    );
  }
}
