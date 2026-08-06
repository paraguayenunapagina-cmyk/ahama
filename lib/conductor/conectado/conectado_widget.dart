import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/conductor/side_bar_conductor/side_bar_conductor_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'conectado_model.dart';
export 'conectado_model.dart';

class ConectadoWidget extends StatefulWidget {
  const ConectadoWidget({super.key});

  static String routeName = 'conectado';
  static String routePath = '/conectado';

  @override
  State<ConectadoWidget> createState() => _ConectadoWidgetState();
}

class _ConectadoWidgetState extends State<ConectadoWidget> {
  late ConectadoModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ConectadoModel());

    _model.switchValue = true;
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ServiciosHistorialRecord>>(
      stream: FFAppState().serviciosHistorial(
        uniqueQueryKey: currentUserUid,
        requestFn: () => queryServiciosHistorialRecord(
          queryBuilder: (serviciosHistorialRecord) =>
              serviciosHistorialRecord.where(
            'idconductor',
            isEqualTo: currentUserReference,
          ),
        ),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).fondosPrincipales,
            body: Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            ),
          );
        }
        List<ServiciosHistorialRecord> conectadoServiciosHistorialRecordList =
            snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).fondosPrincipales,
            drawer: Drawer(
              elevation: 16.0,
              child: wrapWithModel(
                model: _model.sideBarConductorModel,
                updateCallback: () => safeSetState(() {}),
                child: SideBarConductorWidget(),
              ),
            ),
            body: SafeArea(
              top: true,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        AuthUserStreamWidget(
                          builder: (context) => Container(
                            width: double.infinity,
                            height: double.infinity,
                            child: custom_widgets.MapaServiciosCalor(
                              width: double.infinity,
                              height: double.infinity,
                              conductorId: currentUserUid,
                              radioKm: getRemoteConfigInt('radioNotificacion'),
                              hexColor: FlutterFlowTheme.of(context).primary,
                              hexOpacity: 0.2,
                              currencyIso: getRemoteConfigString('currency'),
                              notificationAudioUrl:
                                  'https://firebasestorage.googleapis.com/v0/b/apphive-inc.appspot.com/o/usersmedia%2FejSKpskz2H9YxabeG5x5X?alt=media&token=0fd5a80e-1dbe-46af-afb9-88ea183c616d',
                              languageCode:
                                  FFLocalizations.of(context).languageCode,
                              darkMode: Theme.of(context).brightness ==
                                  Brightness.dark,
                              saldo: valueOrDefault(
                                  currentUserDocument?.balance, 0.0),
                              paqueteria:
                                  currentUserDocument!.infoConductor.paqueteria,
                              estadoConductor:
                                  currentUserDocument!.infoConductor.estado,
                              categoriaConductor:
                                  currentUserDocument!.infoConductor.categoria,
                              referencia: (servicio) async {
                                context.pushNamed(
                                  OportunidadWidget.routeName,
                                  queryParameters: {
                                    'oportunidadDetalle': serializeParam(
                                      servicio,
                                      ParamType.DocumentReference,
                                    ),
                                  }.withoutNulls,
                                );
                              },
                              desconectar: () async {
                                var _shouldSetState = false;
                                await Future.delayed(
                                  Duration(
                                    milliseconds: 1000,
                                  ),
                                );
                                _model.detenerPorFaltaDeSaldo =
                                    await actions.stopLocationUpdates(
                                  currentUserUid,
                                );
                                _shouldSetState = true;
                                if (_model.detenerPorFaltaDeSaldo!) {
                                  context.goNamed(
                                    DesconectadoWidget.routeName,
                                    extra: <String, dynamic>{
                                      '__transition_info__': TransitionInfo(
                                        hasTransition: true,
                                        transitionType: PageTransitionType.fade,
                                      ),
                                    },
                                  );

                                  if (_shouldSetState) safeSetState(() {});
                                  return;
                                } else {
                                  if (_shouldSetState) safeSetState(() {});
                                  return;
                                }

                                if (_shouldSetState) safeSetState(() {});
                              },
                              servicio: (ref) async {
                                context.goNamed(
                                  DetalleTomadoWidget.routeName,
                                  queryParameters: {
                                    'servicio': serializeParam(
                                      ref,
                                      ParamType.DocumentReference,
                                    ),
                                  }.withoutNulls,
                                );
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 35.0, 0.0, 0.0),
                          child: Container(
                            width: MediaQuery.sizeOf(context).width * 1.0,
                            height: 81.7,
                            decoration: BoxDecoration(),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  15.0, 0.0, 15.0, 0.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Flexible(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Align(
                                          alignment:
                                              AlignmentDirectional(-1.0, 0.0),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              boxShadow: [
                                                BoxShadow(
                                                  blurRadius: 4.0,
                                                  color: Color(0x18000000),
                                                  offset: Offset(
                                                    0.0,
                                                    2.0,
                                                  ),
                                                )
                                              ],
                                              borderRadius:
                                                  BorderRadius.circular(24.0),
                                            ),
                                            child: FlutterFlowIconButton(
                                              borderRadius: 999.0,
                                              buttonSize: 40.0,
                                              fillColor:
                                                  FlutterFlowTheme.of(context)
                                                      .colorBotonesSecundarios,
                                              icon: Icon(
                                                Icons.menu,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                size: 20.0,
                                              ),
                                              onPressed: () async {
                                                scaffoldKey.currentState!
                                                    .openDrawer();
                                              },
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Flexible(
                                    child: InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        context.pushNamed(
                                          MovimientosWidget.routeName,
                                          extra: <String, dynamic>{
                                            '__transition_info__':
                                                TransitionInfo(
                                              hasTransition: true,
                                              transitionType:
                                                  PageTransitionType.fade,
                                            ),
                                          },
                                        );
                                      },
                                      child: Container(
                                        width: double.infinity,
                                        height: 44.9,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .gananciaDia,
                                          boxShadow: [
                                            BoxShadow(
                                              blurRadius: 4.0,
                                              color: Color(0x33000000),
                                              offset: Offset(
                                                0.0,
                                                2.0,
                                              ),
                                            )
                                          ],
                                          borderRadius:
                                              BorderRadius.circular(14.0),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.monetization_on_sharp,
                                              color: Color(0xFFFFC000),
                                              size: 24.0,
                                            ),
                                            Expanded(
                                              child: AutoSizeText(
                                                '${getRemoteConfigString('currency')}${formatNumber(
                                                  functions.netEarningsToday(
                                                      conectadoServiciosHistorialRecordList
                                                          .toList()),
                                                  formatType: FormatType.custom,
                                                  format: '#,###',
                                                  locale: 'es',
                                                )}'
                                                    .maybeHandleOverflow(
                                                  maxChars: 16,
                                                ),
                                                textAlign: TextAlign.center,
                                                minFontSize: 10.0,
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .textos,
                                                      fontSize: 16.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                              ),
                                            ),
                                          ]
                                              .divide(SizedBox(width: 5.0))
                                              .addToStart(SizedBox(width: 5.0))
                                              .addToEnd(SizedBox(width: 5.0)),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Flexible(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Align(
                                          alignment:
                                              AlignmentDirectional(1.0, 0.0),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(999.0),
                                                topRight:
                                                    Radius.circular(999.0),
                                                bottomLeft:
                                                    Radius.circular(999.0),
                                                bottomRight:
                                                    Radius.circular(999.0),
                                              ),
                                            ),
                                            child: Switch.adaptive(
                                              value: _model.switchValue!,
                                              onChanged: (newValue) async {
                                                safeSetState(() => _model
                                                    .switchValue = newValue);

                                                if (!newValue) {
                                                  var _shouldSetState = false;
                                                  _model.desconectarConductor =
                                                      await actions
                                                          .stopLocationUpdates(
                                                    currentUserUid,
                                                  );
                                                  _shouldSetState = true;
                                                  if (_model
                                                      .desconectarConductor!) {
                                                    context.goNamed(
                                                      DesconectadoWidget
                                                          .routeName,
                                                      extra: <String, dynamic>{
                                                        '__transition_info__':
                                                            TransitionInfo(
                                                          hasTransition: true,
                                                          transitionType:
                                                              PageTransitionType
                                                                  .fade,
                                                        ),
                                                      },
                                                    );

                                                    if (_shouldSetState)
                                                      safeSetState(() {});
                                                    return;
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getVariableText(
                                                            esText:
                                                                'Error al desconectar conductor, revisa tu conexión',
                                                            enText:
                                                                'Error disconnecting driver, check your connection',
                                                          ),
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 2100),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .error,
                                                      ),
                                                    );
                                                    if (_shouldSetState)
                                                      safeSetState(() {});
                                                    return;
                                                  }

                                                  if (_shouldSetState)
                                                    safeSetState(() {});
                                                }
                                              },
                                              activeColor:
                                                  FlutterFlowTheme.of(context)
                                                      .colorBotonesSinPresionar,
                                              activeTrackColor:
                                                  FlutterFlowTheme.of(context)
                                                      .colorBotonesSecundarios,
                                              inactiveTrackColor:
                                                  FlutterFlowTheme.of(context)
                                                      .alternate,
                                              inactiveThumbColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ].divide(SizedBox(width: 0.0)),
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
        );
      },
    );
  }
}
