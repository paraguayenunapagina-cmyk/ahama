import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/conductor/ofertar/ofertar_widget.dart';
import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'oportunidad_model.dart';
export 'oportunidad_model.dart';

class OportunidadWidget extends StatefulWidget {
  const OportunidadWidget({
    super.key,
    this.oportunidadDetalle,
  });

  final DocumentReference? oportunidadDetalle;

  static String routeName = 'oportunidad';
  static String routePath = '/oportunidad';

  @override
  State<OportunidadWidget> createState() => _OportunidadWidgetState();
}

class _OportunidadWidgetState extends State<OportunidadWidget> {
  late OportunidadModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OportunidadModel());

    getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0), cached: true)
        .then((loc) => safeSetState(() => currentUserLocationValue = loc));

    _model.notaFocusNode ??= FocusNode();
    _model.notaFocusNode!.addListener(() => safeSetState(() {}));
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (currentUserLocationValue == null) {
      return Container(
        color: FlutterFlowTheme.of(context).primaryBackground,
        child: Center(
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

    return StreamBuilder<ServiciosRecord>(
      stream: _model.servicioOportunidad(
        uniqueQueryKey: valueOrDefault<String>(
          widget.oportunidadDetalle?.id,
          'id',
        ),
        requestFn: () =>
            ServiciosRecord.getDocument(widget.oportunidadDetalle!),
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

        final oportunidadServiciosRecord = snapshot.data!;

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
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            width: double.infinity,
                            height: 309.2,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                            ),
                            child: Stack(
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: double.infinity,
                                  child:
                                      custom_widgets.CustomMapWidgetServicios(
                                    width: double.infinity,
                                    height: double.infinity,
                                    lineColor: Color(0xFF0E77F9),
                                    coordenadasOrigen:
                                        oportunidadServiciosRecord
                                            .serviceInfo.coordenadasOrigen!,
                                    coordenadasDestino:
                                        oportunidadServiciosRecord
                                            .serviceInfo.coordenadasDestino!,
                                    pedidoRef: widget.oportunidadDetalle!,
                                    originColor: Color(0xFF0E77F9),
                                    destinationColor:
                                        FlutterFlowTheme.of(context).primary,
                                    isDarkMode: Theme.of(context).brightness ==
                                        Brightness.dark,
                                    ref: (ref) async {
                                      await Future.delayed(
                                        Duration(
                                          milliseconds: 1000,
                                        ),
                                      );
                                      if (ref != null) {
                                        if (functions.convertirDocRefConductor(
                                                ref) ==
                                            currentUserUid) {
                                          context.goNamed(
                                            DetalleTomadoWidget.routeName,
                                            queryParameters: {
                                              'servicio': serializeParam(
                                                oportunidadServiciosRecord
                                                    .reference,
                                                ParamType.DocumentReference,
                                              ),
                                            }.withoutNulls,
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
                                          context.safePop();
                                          return;
                                        }
                                      } else {
                                        return;
                                      }
                                    },
                                    empty: () async {
                                      context.safePop();
                                    },
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      20.0, 40.0, 20.0, 0.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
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
                                              BorderRadius.circular(24.0),
                                        ),
                                        child: FlutterFlowIconButton(
                                          borderRadius: 900.0,
                                          buttonSize: 40.0,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .colorBotonesSecundarios,
                                          icon: Icon(
                                            Icons.chevron_left_sharp,
                                            color: FlutterFlowTheme.of(context)
                                                .textosSecundarios,
                                            size: 24.0,
                                          ),
                                          onPressed: () async {
                                            context.safePop();
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                20.0, 10.0, 20.0, 25.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 8.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      if (oportunidadServiciosRecord
                                              .serviceInfo.tipoServicio ==
                                          'express')
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 15.0, 0.0, 15.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 0.0, 10.0, 0.0),
                                                  child: FFButtonWidget(
                                                    onPressed: () {
                                                      print(
                                                          'Button pressed ...');
                                                    },
                                                    text:
                                                        oportunidadServiciosRecord
                                                            .serviceInfo
                                                            .categoria,
                                                    icon: Icon(
                                                      Icons
                                                          .directions_car_outlined,
                                                      size: 15.0,
                                                    ),
                                                    options: FFButtonOptions(
                                                      height: 35.0,
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  10.0,
                                                                  0.0,
                                                                  10.0,
                                                                  0.0),
                                                      iconPadding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .fondoGanancia,
                                                      textStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .override(
                                                                font: GoogleFonts
                                                                    .interTight(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .iconoGanancia,
                                                                fontSize: 14.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontStyle,
                                                              ),
                                                      elevation: 0.0,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              6.0),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 0.0, 10.0, 0.0),
                                                  child: FFButtonWidget(
                                                    onPressed: () {
                                                      print(
                                                          'Button pressed ...');
                                                    },
                                                    text: FFLocalizations.of(
                                                                    context)
                                                                .languageCode ==
                                                            'es'
                                                        ? oportunidadServiciosRecord
                                                            .serviceInfo.metodo
                                                        : ((oportunidadServiciosRecord
                                                                        .serviceInfo
                                                                        .metodo ==
                                                                    'Efectivo') ||
                                                                (oportunidadServiciosRecord
                                                                        .serviceInfo
                                                                        .metodo ==
                                                                    'efectivo')
                                                            ? 'Cash'
                                                            : oportunidadServiciosRecord
                                                                .serviceInfo
                                                                .metodo),
                                                    icon: Icon(
                                                      Icons.payment_rounded,
                                                      size: 15.0,
                                                    ),
                                                    options: FFButtonOptions(
                                                      height: 35.0,
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  10.0,
                                                                  0.0,
                                                                  10.0,
                                                                  0.0),
                                                      iconPadding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .tarjetaFondo,
                                                      textStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .override(
                                                                font: GoogleFonts
                                                                    .interTight(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .tarjetaIcono,
                                                                fontSize: 14.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontStyle,
                                                              ),
                                                      elevation: 0.0,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              6.0),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0,
                                            valueOrDefault<double>(
                                              oportunidadServiciosRecord
                                                          .serviceInfo
                                                          .tipoServicio ==
                                                      'express'
                                                  ? 0.0
                                                  : 25.0,
                                              0.0,
                                            ),
                                            0.0,
                                            0.0),
                                        child: Text(
                                          '${formatNumber(
                                            oportunidadServiciosRecord
                                                .precioBase,
                                            formatType: FormatType.custom,
                                            currency: '\$',
                                            format: '#,###',
                                            locale: 'es',
                                          )} • ${functions.calcularDistanciaKm(currentUserLocationValue!, oportunidadServiciosRecord.serviceInfo.coordenadasOrigen!)}',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyLarge
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyLarge
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .textoPlaca,
                                                fontSize: 25.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontStyle,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 20.0, 55.0, 15.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.trip_origin,
                                                  color: Color(0xFF0E77F9),
                                                  size: 15.0,
                                                ),
                                                Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 2.0, 0.0, 0.0),
                                                  child: Container(
                                                    width: 3.0,
                                                    height: 40.0,
                                                    decoration: BoxDecoration(
                                                      color: Color(0xCFE9EAEA),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              width: 273.6,
                                              decoration: BoxDecoration(),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        7.0, 0.0, 0.0, 0.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      oportunidadServiciosRecord
                                                                  .serviceInfo
                                                                  .tipoServicio ==
                                                              'express'
                                                          ? '${FFLocalizations.of(context).getVariableText(
                                                              esText:
                                                                  'Origen - ',
                                                              enText:
                                                                  'Origin - ',
                                                            )}${functions.calcularDistanciaKm(currentUserLocationValue!, oportunidadServiciosRecord.serviceInfo.coordenadasOrigen!)}'
                                                          : '${FFLocalizations.of(context).getVariableText(
                                                              esText:
                                                                  'Recogida - ',
                                                              enText:
                                                                  'Pick up - ',
                                                            )}${functions.calcularDistanciaKm(currentUserLocationValue!, oportunidadServiciosRecord.serviceInfo.coordenadasOrigen!)}',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xF896A7B2),
                                                                fontSize: 16.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  5.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        oportunidadServiciosRecord
                                                            .serviceInfo
                                                            .direccionOrigen,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  fontSize:
                                                                      16.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontStyle: FlutterFlowTheme.of(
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
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 55.0, 30.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Icon(
                                                  Icons.trip_origin,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  size: 15.0,
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Container(
                                              width: 273.6,
                                              decoration: BoxDecoration(),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        7.0, 0.0, 0.0, 0.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      oportunidadServiciosRecord
                                                                  .serviceInfo
                                                                  .tipoServicio ==
                                                              'express'
                                                          ? '${FFLocalizations.of(context).getVariableText(
                                                              esText:
                                                                  'Destino - ',
                                                              enText:
                                                                  'Destination - ',
                                                            )}${functions.calcularDistanciaKm(oportunidadServiciosRecord.serviceInfo.coordenadasOrigen!, oportunidadServiciosRecord.serviceInfo.coordenadasDestino!)}'
                                                          : '${FFLocalizations.of(context).getVariableText(
                                                              esText:
                                                                  'Entrega - ',
                                                              enText:
                                                                  'Delivery - ',
                                                            )}${functions.calcularDistanciaKm(oportunidadServiciosRecord.serviceInfo.coordenadasOrigen!, oportunidadServiciosRecord.serviceInfo.coordenadasDestino!)}',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xF896A7B2),
                                                                fontSize: 16.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  5.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Text(
                                                        oportunidadServiciosRecord
                                                            .serviceInfo
                                                            .direccionDestino,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  fontSize:
                                                                      16.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontStyle: FlutterFlowTheme.of(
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
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                if (oportunidadServiciosRecord
                                        .serviceInfo.tipoServicio ==
                                    'paqueteria')
                                  Divider(
                                    height: 30.0,
                                    thickness: 1.0,
                                    color: FlutterFlowTheme.of(context)
                                        .colorBotonesSecundarios,
                                  ),
                                if (oportunidadServiciosRecord
                                        .serviceInfo.tipoServicio ==
                                    'paqueteria')
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 25.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 2.0, 0.0, 10.0),
                                          child: AutoSizeText(
                                            FFLocalizations.of(context).getText(
                                              'qal4bjjf' /* Tipo de envío */,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyLarge
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyLarge
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .textosSecundarios,
                                                  fontSize: 14.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyLarge
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 5.0, 0.0, 10.0),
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
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          10.0, 0.0, 20.0, 0.0),
                                                  child: Text(
                                                    (oportunidadServiciosRecord
                                                                    .serviceInfo
                                                                    .categoria ==
                                                                'mediana') ||
                                                            (oportunidadServiciosRecord
                                                                    .serviceInfo
                                                                    .categoria ==
                                                                'grande')
                                                        ? FFLocalizations.of(
                                                                context)
                                                            .getVariableText(
                                                            esText:
                                                                'Recoger caja ${oportunidadServiciosRecord.serviceInfo.categoria}',
                                                            enText:
                                                                'Pick up ${oportunidadServiciosRecord.serviceInfo.categoria == 'mediana' ? 'medium box' : 'large box'}',
                                                          )
                                                        : FFLocalizations.of(
                                                                context)
                                                            .getVariableText(
                                                            esText:
                                                                'Recoger sobres o documentos',
                                                            enText:
                                                                'Collect envelopes or documents',
                                                          ),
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
                                                          fontSize: 15.0,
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
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 20.0, 0.0, 10.0),
                                          child: AutoSizeText(
                                            FFLocalizations.of(context).getText(
                                              '8jjwfxll' /* Fotos del paquete */,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyLarge
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyLarge
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .textosSecundarios,
                                                  fontSize: 14.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyLarge
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                        Align(
                                          alignment:
                                              AlignmentDirectional(-1.0, 0.0),
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 10.0, 0.0, 0.0),
                                            child: Builder(
                                              builder: (context) {
                                                final fotosPaquete =
                                                    oportunidadServiciosRecord
                                                        .imagenesEnvio
                                                        .map((e) => e)
                                                        .toList();

                                                return SingleChildScrollView(
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: List.generate(
                                                            fotosPaquete.length,
                                                            (fotosPaqueteIndex) {
                                                      final fotosPaqueteItem =
                                                          fotosPaquete[
                                                              fotosPaqueteIndex];
                                                      return Container(
                                                        width: 70.0,
                                                        height: 70.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      12.0),
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .fondosFields,
                                                            width: 4.0,
                                                          ),
                                                        ),
                                                        child: InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            await Navigator
                                                                .push(
                                                              context,
                                                              PageTransition(
                                                                type:
                                                                    PageTransitionType
                                                                        .fade,
                                                                child:
                                                                    FlutterFlowExpandedImageView(
                                                                  image:
                                                                      CachedNetworkImage(
                                                                    fadeInDuration:
                                                                        Duration(
                                                                            milliseconds:
                                                                                500),
                                                                    fadeOutDuration:
                                                                        Duration(
                                                                            milliseconds:
                                                                                500),
                                                                    imageUrl:
                                                                        valueOrDefault<
                                                                            String>(
                                                                      fotosPaqueteItem,
                                                                      'https://firebasestorage.googleapis.com/v0/b/apphive-inc.appspot.com/o/usersmedia%2F8hcdJty348FERcN69uWsgq?alt=media&token=8b12104e-9dc8-456b-a5c1-6bc8c5235250',
                                                                    ),
                                                                    fit: BoxFit
                                                                        .contain,
                                                                    errorWidget: (context,
                                                                            error,
                                                                            stackTrace) =>
                                                                        Image
                                                                            .asset(
                                                                      'assets/images/error_image.jpg',
                                                                      fit: BoxFit
                                                                          .contain,
                                                                    ),
                                                                  ),
                                                                  allowRotation:
                                                                      false,
                                                                  tag: valueOrDefault<
                                                                      String>(
                                                                    fotosPaqueteItem,
                                                                    'https://firebasestorage.googleapis.com/v0/b/apphive-inc.appspot.com/o/usersmedia%2F8hcdJty348FERcN69uWsgq?alt=media&token=8b12104e-9dc8-456b-a5c1-6bc8c5235250' +
                                                                        '$fotosPaqueteIndex',
                                                                  ),
                                                                  useHeroAnimation:
                                                                      true,
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                          child: Hero(
                                                            tag: valueOrDefault<
                                                                String>(
                                                              fotosPaqueteItem,
                                                              'https://firebasestorage.googleapis.com/v0/b/apphive-inc.appspot.com/o/usersmedia%2F8hcdJty348FERcN69uWsgq?alt=media&token=8b12104e-9dc8-456b-a5c1-6bc8c5235250' +
                                                                  '$fotosPaqueteIndex',
                                                            ),
                                                            transitionOnUserGestures:
                                                                true,
                                                            child: ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                              child:
                                                                  CachedNetworkImage(
                                                                fadeInDuration:
                                                                    Duration(
                                                                        milliseconds:
                                                                            500),
                                                                fadeOutDuration:
                                                                    Duration(
                                                                        milliseconds:
                                                                            500),
                                                                imageUrl:
                                                                    valueOrDefault<
                                                                        String>(
                                                                  fotosPaqueteItem,
                                                                  'https://firebasestorage.googleapis.com/v0/b/apphive-inc.appspot.com/o/usersmedia%2F8hcdJty348FERcN69uWsgq?alt=media&token=8b12104e-9dc8-456b-a5c1-6bc8c5235250',
                                                                ),
                                                                width: 300.0,
                                                                height: 200.0,
                                                                fit: BoxFit
                                                                    .cover,
                                                                errorWidget: (context,
                                                                        error,
                                                                        stackTrace) =>
                                                                    Image.asset(
                                                                  'assets/images/error_image.jpg',
                                                                  width: 300.0,
                                                                  height: 200.0,
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    })
                                                        .divide(SizedBox(
                                                            width: 12.0))
                                                        .addToStart(SizedBox(
                                                            width: 0.0))
                                                        .addToEnd(SizedBox(
                                                            width: 24.0)),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                Divider(
                                  height: 30.0,
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context)
                                      .colorBotonesSecundarios,
                                ),
                                if (oportunidadServiciosRecord
                                            .serviceInfo.nota !=
                                        '')
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 20.0, 0.0, 20.0),
                                    child: TextFormField(
                                      controller: _model.notaTextController ??=
                                          TextEditingController(
                                        text: oportunidadServiciosRecord
                                            .serviceInfo.nota,
                                      ),
                                      focusNode: _model.notaFocusNode,
                                      autofocus: false,
                                      textCapitalization:
                                          TextCapitalization.words,
                                      readOnly: true,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        labelText:
                                            FFLocalizations.of(context).getText(
                                          '0inlv2v9' /* Nota del cliente */,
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
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .textosSecundarios,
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
                                        alignLabelWithHint: true,
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                        errorStyle: FlutterFlowTheme.of(context)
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
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .textosSecundarios,
                                              fontSize: 12.0,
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
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .bordeEnfocado,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .error,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .fondosFields,
                                        contentPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                16.0, 16.0, 16.0, 16.0),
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
                                            color: FlutterFlowTheme.of(context)
                                                .textosSecundarios,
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
                                      maxLines: 9,
                                      minLines: 5,
                                      cursorColor: FlutterFlowTheme.of(context)
                                          .fondosPrincipales,
                                      validator: _model
                                          .notaTextControllerValidator
                                          .asValidator(context),
                                      inputFormatters: [
                                        if (!isAndroid && !isiOS)
                                          TextInputFormatter.withFunction(
                                              (oldValue, newValue) {
                                            return TextEditingValue(
                                              selection: newValue.selection,
                                              text: newValue.text
                                                  .toCapitalization(
                                                      TextCapitalization.words),
                                            );
                                          }),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (oportunidadServiciosRecord.idconductor == null)
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 30.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          if (getRemoteConfigBool('negociacionPrecio') == true
                              ? !functions.validarOferta(
                                  oportunidadServiciosRecord,
                                  currentUserReference!)
                              : true)
                            Expanded(
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0,
                                    0.0,
                                    valueOrDefault<double>(
                                      getRemoteConfigBool(
                                                  'negociacionPrecio') ==
                                              true
                                          ? 5.0
                                          : 0.0,
                                      0.0,
                                    ),
                                    0.0),
                                child: FFButtonWidget(
                                  onPressed: () async {
                                    currentUserLocationValue =
                                        await getCurrentUserLocation(
                                            defaultLocation: LatLng(0.0, 0.0));
                                    final firestoreBatch =
                                        FirebaseFirestore.instance.batch();
                                    try {
                                      if (getRemoteConfigBool(
                                          'negociacionPrecio')) {
                                        await actions.sendOneSignalNotification(
                                          getRemoteConfigString(
                                              'oneSignalAppId'),
                                          getRemoteConfigString(
                                              'restApiKeyOneSignal'),
                                          getRemoteConfigString(
                                              'IdChannelOneSignal'),
                                          'Recibiste una oferta',
                                          oportunidadServiciosRecord.serviceInfo
                                                      .tipoServicio ==
                                                  'express'
                                              ? 'Un conductor te ha realizado una propuesta de precio'
                                              : 'Un mensajero te ha realizado una propuesta de precio',
                                          oportunidadServiciosRecord
                                              .serviceInfo.idUsuario!.id,
                                          'usuario',
                                          'notificacionnormal.wav',
                                          'unSoloUsuario',
                                        );

                                        firestoreBatch.update(
                                            oportunidadServiciosRecord
                                                .reference,
                                            {
                                              ...mapToFirestore(
                                                {
                                                  'contraofertas':
                                                      FieldValue.arrayUnion([
                                                    getContraofertasFirestoreData(
                                                      createContraofertasStruct(
                                                        id: currentUserReference,
                                                        valor:
                                                            oportunidadServiciosRecord
                                                                .precioBase,
                                                        fecha:
                                                            getCurrentTimestamp
                                                                .toString(),
                                                        infoConductor:
                                                            createInfoRegistroStruct(
                                                          perfil:
                                                              currentUserDocument
                                                                  ?.infoConductor
                                                                  .perfil,
                                                          vehiculo:
                                                              currentUserDocument
                                                                  ?.infoConductor
                                                                  .vehiculo,
                                                          categoria:
                                                              currentUserDocument
                                                                  ?.infoConductor
                                                                  .categoria,
                                                          placas:
                                                              currentUserDocument
                                                                  ?.infoConductor
                                                                  .placas,
                                                          ano: currentUserDocument
                                                              ?.infoConductor
                                                              .ano,
                                                          modelo:
                                                              currentUserDocument
                                                                  ?.infoConductor
                                                                  .modelo,
                                                          marca:
                                                              currentUserDocument
                                                                  ?.infoConductor
                                                                  .marca,
                                                          nombre:
                                                              currentUserDisplayName,
                                                          apellido: valueOrDefault(
                                                              currentUserDocument
                                                                  ?.lastName,
                                                              ''),
                                                          telefono:
                                                              currentPhoneNumber,
                                                          clearUnsetFields:
                                                              false,
                                                        ),
                                                        coordenadas:
                                                            currentUserLocationValue,
                                                        nombre:
                                                            currentUserDisplayName,
                                                        ratingConductor:
                                                            updateCalificacionStruct(
                                                          currentUserDocument
                                                              ?.infoConductor
                                                              .calificacion,
                                                          clearUnsetFields:
                                                              false,
                                                        ),
                                                        clearUnsetFields: false,
                                                      ),
                                                      true,
                                                    )
                                                  ]),
                                                },
                                              ),
                                            });
                                        return;
                                      } else {
                                        await actions.sendOneSignalNotification(
                                          getRemoteConfigString(
                                              'oneSignalAppId'),
                                          getRemoteConfigString(
                                              'restApiKeyOneSignal'),
                                          getRemoteConfigString(
                                              'IdChannelOneSignal'),
                                          'Conductor asignado',
                                          oportunidadServiciosRecord.serviceInfo
                                                      .tipoServicio ==
                                                  'express'
                                              ? 'Un conductor ha aceptado el viaje'
                                              : 'Un mensajero a aceptado el envío',
                                          oportunidadServiciosRecord
                                              .serviceInfo.idUsuario!.id,
                                          'usuario',
                                          'notificacionnormal.wav',
                                          'unSoloUsuario',
                                        );
                                        firestoreBatch.delete(functions
                                            .convertirDocRefOportunidad(widget
                                                .oportunidadDetalle!.id));

                                        firestoreBatch.update(
                                            oportunidadServiciosRecord
                                                .reference,
                                            createServiciosRecordData(
                                              dataConductor:
                                                  createInfoRegistroStruct(
                                                perfil: currentUserDocument
                                                    ?.infoConductor.perfil,
                                                vehiculo:
                                                    oportunidadServiciosRecord
                                                        .dataConductor.vehiculo,
                                                categoria: currentUserDocument
                                                    ?.infoConductor.categoria,
                                                placas: currentUserDocument
                                                    ?.infoConductor.placas,
                                                ano: currentUserDocument
                                                    ?.infoConductor.ano,
                                                modelo: currentUserDocument
                                                    ?.infoConductor.modelo,
                                                marca: currentUserDocument
                                                    ?.infoConductor.marca,
                                                idservicio:
                                                    widget.oportunidadDetalle,
                                                nombre: currentUserDisplayName,
                                                apellido: valueOrDefault(
                                                    currentUserDocument
                                                        ?.lastName,
                                                    ''),
                                                telefono: currentPhoneNumber,
                                                calificacion:
                                                    updateCalificacionStruct(
                                                  currentUserDocument
                                                      ?.infoConductor
                                                      .calificacion,
                                                  clearUnsetFields: false,
                                                ),
                                                clearUnsetFields: false,
                                              ),
                                              times: createTimesStruct(
                                                fechaAceptado:
                                                    getCurrentTimestamp,
                                                clearUnsetFields: false,
                                              ),
                                              estado: 'Esperando conductor',
                                              idconductor: currentUserReference,
                                            ));

                                        firestoreBatch.update(
                                            currentUserReference!,
                                            createUsersRecordData(
                                              infoConductor:
                                                  createInfoRegistroStruct(
                                                idservicio:
                                                    widget.oportunidadDetalle,
                                                clearUnsetFields: false,
                                              ),
                                            ));
                                        return;
                                      }
                                    } finally {
                                      await firestoreBatch.commit();
                                    }
                                  },
                                  text: oportunidadServiciosRecord
                                              .serviceInfo.tipoServicio ==
                                          'express'
                                      ? (getRemoteConfigBool(
                                                  'negociacionPrecio') ==
                                              true
                                          ? FFLocalizations.of(context)
                                              .getVariableText(
                                              esText: 'Postularme',
                                              enText: 'Apply',
                                            )
                                          : FFLocalizations.of(context)
                                              .getVariableText(
                                              esText: 'Aceptar viaje',
                                              enText: 'Accept trip',
                                            ))
                                      : (getRemoteConfigBool(
                                                  'negociacionPrecio') ==
                                              true
                                          ? FFLocalizations.of(context)
                                              .getVariableText(
                                              esText: 'Postularme',
                                              enText: 'Apply',
                                            )
                                          : FFLocalizations.of(context)
                                              .getVariableText(
                                              esText: 'Aceptar envío',
                                              enText: 'Accept delivery',
                                            )),
                                  options: FFButtonOptions(
                                    height: 56.2,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color: FlutterFlowTheme.of(context)
                                        .colorBotonesSecundarios,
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
                                          color: FlutterFlowTheme.of(context)
                                              .textosSecundarios,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                    elevation: 0.0,
                                    borderRadius: BorderRadius.circular(16.0),
                                    hoverColor: Color(0xFFFDFDFD),
                                    hoverTextColor: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                  ),
                                ),
                              ),
                            ),
                          if (getRemoteConfigBool('negociacionPrecio'))
                            Expanded(
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    valueOrDefault<double>(
                                      getRemoteConfigBool(
                                                  'negociacionPrecio') ==
                                              true
                                          ? 5.0
                                          : 0.0,
                                      0.0,
                                    ),
                                    0.0,
                                    0.0,
                                    0.0),
                                child: FFButtonWidget(
                                  onPressed: () async {
                                    await showModalBottomSheet(
                                      isScrollControlled: true,
                                      backgroundColor: Colors.transparent,
                                      enableDrag: false,
                                      context: context,
                                      builder: (context) {
                                        return GestureDetector(
                                          onTap: () {
                                            FocusScope.of(context).unfocus();
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                          },
                                          child: Padding(
                                            padding: MediaQuery.viewInsetsOf(
                                                context),
                                            child: OfertarWidget(
                                              ref: oportunidadServiciosRecord,
                                            ),
                                          ),
                                        );
                                      },
                                    ).then((value) => safeSetState(() {}));
                                  },
                                  text: functions.validarOferta(
                                          oportunidadServiciosRecord,
                                          currentUserReference!)
                                      ? '${FFLocalizations.of(context).getVariableText(
                                          esText: 'Edita tu oferta por ',
                                          enText: 'Edit your offer for ',
                                        )}${formatNumber(
                                          oportunidadServiciosRecord
                                              .contraofertas
                                              .where((e) =>
                                                  e.id?.id ==
                                                  currentUserReference?.id)
                                              .toList()
                                              .firstOrNull
                                              ?.valor,
                                          formatType: FormatType.custom,
                                          currency: '\$',
                                          format: '#,###',
                                          locale: 'es',
                                        )}'
                                      : FFLocalizations.of(context)
                                          .getVariableText(
                                          esText: 'Ofertar',
                                          enText: 'Offer',
                                        ),
                                  options: FFButtonOptions(
                                    height: 56.2,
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
                                          color: FlutterFlowTheme.of(context)
                                              .textos,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                    elevation: 0.0,
                                    borderSide: BorderSide(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                    ),
                                    borderRadius: BorderRadius.circular(16.0),
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .botonesPresionado,
                                    hoverTextColor:
                                        FlutterFlowTheme.of(context).textos,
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
