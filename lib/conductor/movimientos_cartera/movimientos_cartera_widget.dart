import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'movimientos_cartera_model.dart';
export 'movimientos_cartera_model.dart';

class MovimientosCarteraWidget extends StatefulWidget {
  const MovimientosCarteraWidget({super.key});

  @override
  State<MovimientosCarteraWidget> createState() =>
      _MovimientosCarteraWidgetState();
}

class _MovimientosCarteraWidgetState extends State<MovimientosCarteraWidget> {
  late MovimientosCarteraModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MovimientosCarteraModel());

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
      alignment: AlignmentDirectional(0.0, 1.0),
      child: StreamBuilder<List<MovimientosRecord>>(
        stream: FFAppState().movimientos(
          uniqueQueryKey: currentUserUid,
          requestFn: () => queryMovimientosRecord(
            queryBuilder: (movimientosRecord) => movimientosRecord
                .where(
                  'idusuario',
                  isEqualTo: currentUserReference,
                )
                .orderBy('fecha', descending: true),
          ),
        ),
        builder: (context, snapshot) {
          // Customize what your widget looks like when it's loading.
          if (!snapshot.hasData) {
            return Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            );
          }
          List<MovimientosRecord> containerMovimientosRecordList =
              snapshot.data!;

          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).fondosPrincipales,
              borderRadius: BorderRadius.only(),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(18.0, 45.0, 18.0, 0.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            FlutterFlowIconButton(
                              borderRadius: 900.0,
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
                            Expanded(
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    10.0, 0.0, 35.0, 0.0),
                                child: Text(
                                  FFLocalizations.of(context).getText(
                                    '73obsjjb' /* Transacciones */,
                                  ),
                                  textAlign: TextAlign.start,
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .textoPlaca,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Divider(
                          height: 50.0,
                          thickness: 1.0,
                          indent: 15.0,
                          endIndent: 15.0,
                          color: FlutterFlowTheme.of(context)
                              .colorBotonesSecundarios,
                        ),
                        Expanded(
                          child: Builder(
                            builder: (context) {
                              final movimientos =
                                  containerMovimientosRecordList.toList();

                              return ListView.separated(
                                padding: EdgeInsets.fromLTRB(
                                  0,
                                  15.0,
                                  0,
                                  15.0,
                                ),
                                primary: false,
                                scrollDirection: Axis.vertical,
                                itemCount: movimientos.length,
                                separatorBuilder: (_, __) =>
                                    SizedBox(height: 10.0),
                                itemBuilder: (context, movimientosIndex) {
                                  final movimientosItem =
                                      movimientos[movimientosIndex];
                                  return Container(
                                    width: 100.0,
                                    height: 79.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .fondosPrincipales,
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Container(
                                          width: 40.0,
                                          height: 40.0,
                                          decoration: BoxDecoration(
                                            color: () {
                                              if (movimientosItem.tipo ==
                                                  'Comisión') {
                                                return FlutterFlowTheme.of(
                                                        context)
                                                    .fondoComision;
                                              } else if (movimientosItem.tipo ==
                                                  'Ganancia') {
                                                return FlutterFlowTheme.of(
                                                        context)
                                                    .fondoGanancia;
                                              } else if (movimientosItem.tipo ==
                                                  'Pendiente') {
                                                return FlutterFlowTheme.of(
                                                        context)
                                                    .fondoPendiente;
                                              } else if (movimientosItem.tipo ==
                                                  'Recarga') {
                                                return FlutterFlowTheme.of(
                                                        context)
                                                    .fondoRecarga;
                                              } else {
                                                return Color(0x20FD0000);
                                              }
                                            }(),
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                          ),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              if (movimientosItem.tipo ==
                                                  'Recarga')
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: FaIcon(
                                                    FontAwesomeIcons.arrowUp,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .iconoRecarga,
                                                    size: 20.0,
                                                  ),
                                                ),
                                              if (movimientosItem.tipo ==
                                                  'Comisión')
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: FaIcon(
                                                    FontAwesomeIcons
                                                        .moneyBillAlt,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .iconoComision,
                                                    size: 20.0,
                                                  ),
                                                ),
                                              if (movimientosItem.tipo ==
                                                  'Ganancia')
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Icon(
                                                    Icons
                                                        .directions_car_outlined,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .iconoGanancia,
                                                    size: 17.0,
                                                  ),
                                                ),
                                              if (movimientosItem.tipo ==
                                                  'Pendiente')
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Icon(
                                                    Icons.watch_later_outlined,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .iconoPendiente,
                                                    size: 17.0,
                                                  ),
                                                ),
                                              if (movimientosItem.tipo ==
                                                  'RecargaRechazada')
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Icon(
                                                    Icons.close,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .accent2,
                                                    size: 17.0,
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    10.0, 0.0, 0.0, 0.0),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  () {
                                                    if (movimientosItem.tipo ==
                                                        'Comisión') {
                                                      return FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        esText:
                                                            'Comisión por viaje',
                                                        enText:
                                                            'Commission per trip',
                                                      );
                                                    } else if (movimientosItem
                                                            .tipo ==
                                                        'Ganancia') {
                                                      return FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        esText:
                                                            'Ganancia por viaje',
                                                        enText:
                                                            'Profit per trip',
                                                      );
                                                    } else if (movimientosItem
                                                            .tipo ==
                                                        'Pendiente') {
                                                      return FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        esText:
                                                            'Recarga en revisión',
                                                        enText:
                                                            'Pending recharge',
                                                      );
                                                    } else if (movimientosItem
                                                            .tipo ==
                                                        'Recarga') {
                                                      return FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        esText:
                                                            'Recarga de saldo',
                                                        enText:
                                                            'Balance recharge',
                                                      );
                                                    } else {
                                                      return FFLocalizations.of(
                                                              context)
                                                          .getVariableText(
                                                        esText:
                                                            'Recarga rechazada',
                                                        enText:
                                                            'Recharge rejected',
                                                      );
                                                    }
                                                  }(),
                                                  textAlign: TextAlign.start,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textoPlaca,
                                                        fontSize: 15.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 3.0, 0.0, 0.0),
                                                  child: Text(
                                                    () {
                                                      if (movimientosItem
                                                              .tipo ==
                                                          'Comisión') {
                                                        return FFLocalizations
                                                                .of(context)
                                                            .getVariableText(
                                                          esText: 'Cobro',
                                                          enText: 'Service fee',
                                                        );
                                                      } else if (movimientosItem
                                                              .tipo ==
                                                          'Ganancia') {
                                                        return FFLocalizations
                                                                .of(context)
                                                            .getVariableText(
                                                          esText: 'Ganancia',
                                                          enText: 'Revenue',
                                                        );
                                                      } else if (movimientosItem
                                                              .tipo ==
                                                          'Ganancia') {
                                                        return FFLocalizations
                                                                .of(context)
                                                            .getVariableText(
                                                          esText: 'Recarga',
                                                          enText: 'Recharge',
                                                        );
                                                      } else {
                                                        return FFLocalizations
                                                                .of(context)
                                                            .getVariableText(
                                                          esText: 'Recarga',
                                                          enText: 'Recharge',
                                                        );
                                                      }
                                                    }(),
                                                    textAlign: TextAlign.start,
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textosSecundarios,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              () {
                                                if (movimientosItem.tipo ==
                                                    'Comisión') {
                                                  return '- ${getRemoteConfigString('currency')}${formatNumber(
                                                    movimientosItem.valor,
                                                    formatType:
                                                        FormatType.custom,
                                                    format: '#,###',
                                                    locale: 'es',
                                                  )}';
                                                } else if (movimientosItem
                                                        .tipo ==
                                                    'Ganancia') {
                                                  return '+ ${getRemoteConfigString('currency')}${formatNumber(
                                                    movimientosItem.valor,
                                                    formatType:
                                                        FormatType.custom,
                                                    format: '#,###',
                                                    locale: 'es',
                                                  )}';
                                                } else if (movimientosItem
                                                        .tipo ==
                                                    'Recarga') {
                                                  return '+ ${getRemoteConfigString('currency')}${formatNumber(
                                                    movimientosItem.valor,
                                                    formatType:
                                                        FormatType.custom,
                                                    format: '#,###',
                                                    locale: 'es',
                                                  )}';
                                                } else {
                                                  return '${getRemoteConfigString('currency')}${formatNumber(
                                                    movimientosItem.valor,
                                                    formatType:
                                                        FormatType.custom,
                                                    format: '#,###',
                                                    locale: 'es',
                                                  )}';
                                                }
                                              }(),
                                              textAlign: TextAlign.end,
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .bodyMedium
                                                  .override(
                                                    font: GoogleFonts.inter(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .textoPlaca,
                                                    fontSize: 15.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 3.0, 0.0, 0.0),
                                              child: Text(
                                                dateTimeFormat(
                                                          "d/M/y",
                                                          movimientosItem.fecha,
                                                          locale:
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .languageCode,
                                                        ) ==
                                                        dateTimeFormat(
                                                          "d/M/y",
                                                          getCurrentTimestamp,
                                                          locale:
                                                              FFLocalizations.of(
                                                                      context)
                                                                  .languageCode,
                                                        )
                                                    ? dateTimeFormat(
                                                        "Hm",
                                                        movimientosItem.fecha!,
                                                        locale:
                                                            FFLocalizations.of(
                                                                    context)
                                                                .languageCode,
                                                      )
                                                    : dateTimeFormat(
                                                        "dd MMM",
                                                        movimientosItem.fecha!,
                                                        locale:
                                                            FFLocalizations.of(
                                                                    context)
                                                                .languageCode,
                                                      ),
                                                textAlign: TextAlign.end,
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textosSecundarios,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
