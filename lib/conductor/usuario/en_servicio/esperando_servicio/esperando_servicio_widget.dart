import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/conductor/usuario/en_servicio/cancelar_servicio/cancelar_servicio_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'esperando_servicio_model.dart';
export 'esperando_servicio_model.dart';

class EsperandoServicioWidget extends StatefulWidget {
  const EsperandoServicioWidget({
    super.key,
    required this.servicio,
  });

  final DocumentReference? servicio;

  static String routeName = 'esperandoServicio';
  static String routePath = '/esperandoServicio';

  @override
  State<EsperandoServicioWidget> createState() =>
      _EsperandoServicioWidgetState();
}

class _EsperandoServicioWidgetState extends State<EsperandoServicioWidget> {
  late EsperandoServicioModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EsperandoServicioModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<ServiciosRecord>(
      stream: FFAppState().servicio(
        uniqueQueryKey: valueOrDefault<String>(
          widget.servicio?.id,
          'id',
        ),
        requestFn: () => ServiciosRecord.getDocument(widget.servicio!),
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

        final esperandoServicioServiciosRecord = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).fondosPrincipales,
            body: SafeArea(
              top: true,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Stack(
                      alignment: AlignmentDirectional(0.0, 1.0),
                      children: [
                        Container(
                          width: double.infinity,
                          height: double.infinity,
                          decoration: BoxDecoration(
                            color:
                                FlutterFlowTheme.of(context).fondosPrincipales,
                          ),
                          child: Container(
                            width: double.infinity,
                            height: double.infinity,
                            child: custom_widgets.MapaBuscandoConductor(
                              width: double.infinity,
                              height: double.infinity,
                              originLocation: esperandoServicioServiciosRecord
                                  .serviceInfo.coordenadasOrigen!,
                              pinColor: Color(0xFF0864FF),
                              zoom: 16.0,
                              pinCircleRadius: 18.0,
                              radarColor: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Color(0x12F4F4F4)
                                  : Color(0x39F4F4F4),
                              radarSizeFactor: 30.0,
                              categoria: esperandoServicioServiciosRecord
                                  .serviceInfo.categoria,
                              radioKm: 1.0,
                              vehicleColor:
                                  FlutterFlowTheme.of(context).primary,
                              driverPinRadius: 14.0,
                              servicio: esperandoServicioServiciosRecord,
                              rejectButtonColor:
                                  FlutterFlowTheme.of(context).secondary,
                              acceptButtonColor:
                                  FlutterFlowTheme.of(context).primary,
                              currencySymbol: getRemoteConfigString('currency'),
                              badgeTextColor: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              badgeBackgroundColor:
                                  FlutterFlowTheme.of(context).primary,
                              badgeWidth: 80.0,
                              badgeHeight: 30.0,
                              badgeBorderRadius: 8.0,
                              sistemaOferta:
                                  getRemoteConfigBool('negociacionPrecio'),
                              darkMode: Theme.of(context).brightness ==
                                  Brightness.dark,
                              languageCode:
                                  FFLocalizations.of(context).languageCode,
                              callback: () async {
                                context.goNamed(
                                  DetalleServicioWidget.routeName,
                                  queryParameters: {
                                    'servicio': serializeParam(
                                      widget.servicio,
                                      ParamType.DocumentReference,
                                    ),
                                  }.withoutNulls,
                                  extra: <String, dynamic>{
                                    '__transition_info__': TransitionInfo(
                                      hasTransition: true,
                                      transitionType: PageTransitionType.fade,
                                    ),
                                  },
                                );
                              },
                              pasedTime: () async {
                                final firestoreBatch =
                                    FirebaseFirestore.instance.batch();
                                try {
                                  firestoreBatch.delete(
                                      functions.convertirDocRefOportunidad(
                                          currentUserUid));
                                  firestoreBatch.delete(widget.servicio!);

                                  context.goNamed(
                                    PaginaInicioWidget.routeName,
                                    queryParameters: {
                                      'tipo': serializeParam(
                                        'cancelado',
                                        ParamType.String,
                                      ),
                                    }.withoutNulls,
                                    extra: <String, dynamic>{
                                      '__transition_info__': TransitionInfo(
                                        hasTransition: true,
                                        transitionType: PageTransitionType.fade,
                                      ),
                                    },
                                  );
                                } finally {
                                  await firestoreBatch.commit();
                                }
                              },
                            ),
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          height: 23.03,
                          decoration: BoxDecoration(
                            color:
                                FlutterFlowTheme.of(context).fondosPrincipales,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20.0),
                              topRight: Radius.circular(20.0),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 30.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 16.0),
                          child: Text(
                            esperandoServicioServiciosRecord
                                        .serviceInfo.tipoServicio ==
                                    'express'
                                ? FFLocalizations.of(context).getVariableText(
                                    esText: 'Buscando conductores...',
                                    enText: 'Search for drivers...',
                                  )
                                : FFLocalizations.of(context).getVariableText(
                                    esText: 'Buscando mensajero...',
                                    enText: 'Search messenger...',
                                  ),
                            textAlign: TextAlign.start,
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  fontSize: 19.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 20.0, 0.0, 0.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Icon(
                                Icons.attach_money,
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                size: 20.0,
                              ),
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      5.0, 0.0, 0.0, 0.0),
                                  child: Text(
                                    '${FFLocalizations.of(context).getVariableText(
                                      esText: 'Pago con ',
                                      enText: 'Payment with ',
                                    )}${FFLocalizations.of(context).languageCode == 'es' ? esperandoServicioServiciosRecord.serviceInfo.metodo : ((esperandoServicioServiciosRecord.serviceInfo.metodo == 'Efectivo') || (esperandoServicioServiciosRecord.serviceInfo.metodo == 'efectivo') ? 'Cash' : esperandoServicioServiciosRecord.serviceInfo.metodo)}',
                                    style: FlutterFlowTheme.of(context)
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
                                          fontSize: 15.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (esperandoServicioServiciosRecord
                                .serviceInfo.tipoServicio ==
                            'paqueteria')
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 10.0, 0.0, 0.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                FaIcon(
                                  FontAwesomeIcons.boxOpen,
                                  color: Color(0xFF2788F9),
                                  size: 15.0,
                                ),
                                Flexible(
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        10.0, 0.0, 20.0, 0.0),
                                    child: Text(
                                      (esperandoServicioServiciosRecord
                                                      .serviceInfo.categoria ==
                                                  'mediana') ||
                                              (esperandoServicioServiciosRecord
                                                      .serviceInfo.categoria ==
                                                  'grande')
                                          ? FFLocalizations.of(context)
                                              .getVariableText(
                                              esText:
                                                  'Vas a enviar caja ${esperandoServicioServiciosRecord.serviceInfo.categoria}',
                                              enText:
                                                  'You are going to send a ${esperandoServicioServiciosRecord.serviceInfo.categoria == 'mediana' ? 'medium box' : 'large box'}',
                                            )
                                          : FFLocalizations.of(context)
                                              .getVariableText(
                                              esText:
                                                  'Vas a enviar sobres o documentos',
                                              enText:
                                                  'You are going to send envelopes or documents',
                                            ),
                                      style: FlutterFlowTheme.of(context)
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
                                            fontSize: 15.0,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 10.0, 0.0, 10.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              FaIcon(
                                FontAwesomeIcons.solidDotCircle,
                                color: Color(0xFF2788F9),
                                size: 15.0,
                              ),
                              Flexible(
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      10.0, 0.0, 20.0, 0.0),
                                  child: Text(
                                    esperandoServicioServiciosRecord
                                        .serviceInfo.direccionOrigen,
                                    style: FlutterFlowTheme.of(context)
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
                                          fontSize: 15.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 20.0, 20.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              FaIcon(
                                FontAwesomeIcons.solidDotCircle,
                                color: FlutterFlowTheme.of(context).primary,
                                size: 15.0,
                              ),
                              Flexible(
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      10.0, 0.0, 0.0, 0.0),
                                  child: Text(
                                    esperandoServicioServiciosRecord
                                        .serviceInfo.direccionDestino,
                                    style: FlutterFlowTheme.of(context)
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
                                          fontSize: 15.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 15.0, 0.0, 0.0),
                          child: FFButtonWidget(
                            onPressed: () async {
                              await showModalBottomSheet(
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                                context: context,
                                builder: (context) {
                                  return GestureDetector(
                                    onTap: () {
                                      FocusScope.of(context).unfocus();
                                      FocusManager.instance.primaryFocus
                                          ?.unfocus();
                                    },
                                    child: Padding(
                                      padding: MediaQuery.viewInsetsOf(context),
                                      child: CancelarServicioWidget(
                                        servicio:
                                            esperandoServicioServiciosRecord,
                                      ),
                                    ),
                                  );
                                },
                              ).then((value) => safeSetState(() {}));
                            },
                            text: FFLocalizations.of(context).getText(
                              '5i4qir81' /* Cancelar solicitud */,
                            ),
                            options: FFButtonOptions(
                              height: 56.99,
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
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).textos,
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                              elevation: 0.0,
                              borderRadius: BorderRadius.circular(20.0),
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
        );
      },
    );
  }
}
