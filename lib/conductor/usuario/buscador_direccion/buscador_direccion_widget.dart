import '/backend/api_requests/api_calls.dart';
import '/conductor/usuario/busqueda_mapa/busqueda_mapa_widget.dart';
import '/conductor/usuario/fuera_de_zona/fuera_de_zona_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'buscador_direccion_model.dart';
export 'buscador_direccion_model.dart';

class BuscadorDireccionWidget extends StatefulWidget {
  const BuscadorDireccionWidget({
    super.key,
    required this.tipo,
    required this.modalidad,
  });

  final String? tipo;
  final String? modalidad;

  @override
  State<BuscadorDireccionWidget> createState() =>
      _BuscadorDireccionWidgetState();
}

class _BuscadorDireccionWidgetState extends State<BuscadorDireccionWidget> {
  late BuscadorDireccionModel _model;

  LatLng? currentUserLocationValue;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BuscadorDireccionModel());

    _model.buscarAddressTextController ??= TextEditingController();
    _model.buscarAddressFocusNode ??= FocusNode();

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

    return Align(
      alignment: AlignmentDirectional(0.0, 1.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(0.0),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 2.0,
            sigmaY: 2.0,
          ),
          child: Container(
            height: MediaQuery.sizeOf(context).height * 0.95,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).fondosPrincipales,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20.0),
                topRight: Radius.circular(20.0),
              ),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 40.0, 16.0, 10.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        FlutterFlowIconButton(
                          borderRadius: 900.0,
                          buttonSize: 40.0,
                          fillColor: FlutterFlowTheme.of(context)
                              .colorBotonesSecundarios,
                          icon: Icon(
                            Icons.chevron_left_rounded,
                            color:
                                FlutterFlowTheme.of(context).textosSecundarios,
                            size: 15.0,
                          ),
                          onPressed: () async {
                            Navigator.pop(context);
                          },
                        ),
                        Expanded(
                          child: Text(
                            widget.tipo == 'express'
                                ? (widget.tipo == 'origen'
                                    ? FFLocalizations.of(context)
                                        .getVariableText(
                                        esText:
                                            'Ingresa la dirección de origen',
                                        enText: 'Enter the origin address',
                                      )
                                    : FFLocalizations.of(context)
                                        .getVariableText(
                                        esText:
                                            'Ingresa la dirección de destino',
                                        enText: 'Enter the destination address',
                                      ))
                                : (widget.tipo == 'origen'
                                    ? FFLocalizations.of(context)
                                        .getVariableText(
                                        esText:
                                            'Ingresa la dirección de recogida',
                                        enText: 'Enter the pickup address',
                                      )
                                    : FFLocalizations.of(context)
                                        .getVariableText(
                                        esText:
                                            'Ingresa la dirección de entrega',
                                        enText: 'Enter the delivery address',
                                      )),
                            textAlign: TextAlign.center,
                            style: FlutterFlowTheme.of(context)
                                .headlineSmall
                                .override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .fontStyle,
                                  ),
                                  color:
                                      FlutterFlowTheme.of(context).textoPlaca,
                                  fontSize: 15.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontStyle,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 15.0, 20.0, 15.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Container(
                            width: 300.0,
                            child: TextFormField(
                              controller: _model.buscarAddressTextController,
                              focusNode: _model.buscarAddressFocusNode,
                              onChanged: (_) => EasyDebounce.debounce(
                                '_model.buscarAddressTextController',
                                Duration(milliseconds: 2000),
                                () async {
                                  currentUserLocationValue =
                                      await getCurrentUserLocation(
                                          defaultLocation: LatLng(0.0, 0.0));
                                  await Future.delayed(
                                    Duration(
                                      milliseconds: 300,
                                    ),
                                  );
                                  _model.apiResult8nn =
                                      await PlacesAutocompleteCall.call(
                                    query:
                                        _model.buscarAddressTextController.text,
                                    paisISOList: FFAppConstants.paises,
                                    lat: functions.extraerLatyLong(
                                        'lat', currentUserLocationValue!),
                                    lng: functions.extraerLatyLong(
                                        'lng', currentUserLocationValue!),
                                    radius: getRemoteConfigInt(
                                            'radioBuscadorDireccion')
                                        .toDouble(),
                                    sessionToken: FFAppState().sessionToken,
                                    googleApiKey:
                                        FFDevEnvironmentValues().apiMaps,
                                  );

                                  safeSetState(() {});
                                },
                              ),
                              autofocus: false,
                              obscureText: false,
                              decoration: InputDecoration(
                                labelStyle: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .textosSecundarios,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                hintText: FFLocalizations.of(context).getText(
                                  '7bqwczdh' /* Buscar una dirección */,
                                ),
                                hintStyle: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.2,
                                  ),
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: FlutterFlowTheme.of(context)
                                        .fondosFields,
                                    width: 1.2,
                                  ),
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: FlutterFlowTheme.of(context).error,
                                    width: 1.2,
                                  ),
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: FlutterFlowTheme.of(context).error,
                                    width: 1.2,
                                  ),
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                filled: true,
                                fillColor:
                                    FlutterFlowTheme.of(context).fondosFields,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .textosSecundarios,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              validator: _model
                                  .buscarAddressTextControllerValidator
                                  .asValidator(context),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                    child: InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        await showModalBottomSheet(
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          enableDrag: false,
                          context: context,
                          builder: (context) {
                            return Padding(
                              padding: MediaQuery.viewInsetsOf(context),
                              child: BusquedaMapaWidget(
                                tipoBusqueda: widget.tipo!,
                                modalidad: widget.modalidad!,
                              ),
                            );
                          },
                        ).then((value) => safeSetState(() {}));
                      },
                      child: Container(
                        width: double.infinity,
                        height: 57.13,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).fondosPrincipales,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Icon(
                              Icons.my_location,
                              color: Color(0xFF2788F9),
                              size: 20.0,
                            ),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    10.0, 0.0, 0.0, 0.0),
                                child: Text(
                                  FFLocalizations.of(context).getText(
                                    'tdqfbxp6' /* Buscar en el mapa */,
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
                                        color: Color(0xFF2788F9),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Builder(
                    builder: (context) {
                      final direcciones = PlacesAutocompleteCall.data(
                            (_model.apiResult8nn?.jsonBody ?? ''),
                          )?.toList() ??
                          [];

                      return ListView.builder(
                        padding: EdgeInsets.zero,
                        primary: false,
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount: direcciones.length,
                        itemBuilder: (context, direccionesIndex) {
                          final direccionesItem = direcciones[direccionesIndex];
                          return Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 9.0, 0.0, 9.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                var _shouldSetState = false;
                                _model.detailsPlace =
                                    await GooglePlacesDetailsCall.call(
                                  placeId: getJsonField(
                                    direccionesItem,
                                    r'''$.placePrediction.placeId''',
                                  ).toString(),
                                  key: FFDevEnvironmentValues().apiMaps,
                                  sessionToken: FFAppState().sessionToken,
                                );

                                _shouldSetState = true;
                                _model.resultado =
                                    await actions.checkZoneForAddress(
                                  functions.convertirCoordenadas(
                                      getJsonField(
                                        (_model.detailsPlace?.jsonBody ?? ''),
                                        r'''$.result.geometry.location.lat''',
                                      ).toString(),
                                      getJsonField(
                                        (_model.detailsPlace?.jsonBody ?? ''),
                                        r'''$.result.geometry.location.lng''',
                                      ).toString()),
                                );
                                _shouldSetState = true;
                                if (_model.resultado == 'Fuera de zona') {
                                  await showModalBottomSheet(
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    context: context,
                                    builder: (context) {
                                      return Padding(
                                        padding:
                                            MediaQuery.viewInsetsOf(context),
                                        child: FueraDeZonaWidget(),
                                      );
                                    },
                                  ).then((value) => safeSetState(() {}));

                                  if (_shouldSetState) safeSetState(() {});
                                  return;
                                } else if (_model.resultado == 'error') {
                                  await showDialog(
                                    context: context,
                                    builder: (alertDialogContext) {
                                      return AlertDialog(
                                        content: Text(
                                            FFLocalizations.of(context)
                                                .getVariableText(
                                          esText:
                                              'Error al encontrar dirección dentro del polígono',
                                          enText:
                                              'Error finding address within polygon',
                                        )),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Navigator.pop(
                                                alertDialogContext),
                                            child: Text('Ok'),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                  if (_shouldSetState) safeSetState(() {});
                                  return;
                                } else {
                                  if (widget.tipo == 'origen') {
                                    FFAppState().updateDireccionesStruct(
                                      (e) => e
                                        ..direccionOrigen =
                                            valueOrDefault<String>(
                                          getJsonField(
                                            direccionesItem,
                                            r'''$.placePrediction.structuredFormat.secondaryText.text''',
                                          )?.toString(),
                                          'descripcion',
                                        )
                                        ..coordenadasOrigen =
                                            functions.convertirCoordenadas(
                                                getJsonField(
                                                  (_model.detailsPlace
                                                          ?.jsonBody ??
                                                      ''),
                                                  r'''$.result.geometry.location.lat''',
                                                ).toString(),
                                                getJsonField(
                                                  (_model.detailsPlace
                                                          ?.jsonBody ??
                                                      ''),
                                                  r'''$.result.geometry.location.lng''',
                                                ).toString())
                                        ..zonaid = _model.resultado,
                                    );
                                    FFAppState().update(() {});
                                    Navigator.pop(context);
                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  } else {
                                    FFAppState().updateDireccionesStruct(
                                      (e) => e
                                        ..direccionDestino =
                                            valueOrDefault<String>(
                                          getJsonField(
                                            direccionesItem,
                                            r'''$.placePrediction.structuredFormat.secondaryText.text''',
                                          )?.toString(),
                                          'descripcion',
                                        )
                                        ..coordenadasDestino =
                                            functions.convertirCoordenadas(
                                                getJsonField(
                                                  (_model.detailsPlace
                                                          ?.jsonBody ??
                                                      ''),
                                                  r'''$.result.geometry.location.lat''',
                                                ).toString(),
                                                getJsonField(
                                                  (_model.detailsPlace
                                                          ?.jsonBody ??
                                                      ''),
                                                  r'''$.result.geometry.location.lng''',
                                                ).toString()),
                                    );
                                    FFAppState().update(() {});
                                    Navigator.pop(context);
                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  }
                                }

                                if (_shouldSetState) safeSetState(() {});
                              },
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        24.0, 15.0, 24.0, 15.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.stretch,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 15.0, 0.0),
                                                child: Text(
                                                  valueOrDefault<String>(
                                                    getJsonField(
                                                      direccionesItem,
                                                      r'''$.placePrediction.structuredFormat.mainText.text''',
                                                    )?.toString(),
                                                    'titulo',
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        fontSize: 14.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 4.0, 15.0, 0.0),
                                                child: Text(
                                                  valueOrDefault<String>(
                                                    getJsonField(
                                                      direccionesItem,
                                                      r'''$.placePrediction.structuredFormat.secondaryText.text''',
                                                    )?.toString(),
                                                    'descripcion',
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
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
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        fontSize: 13.0,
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
                                        if (valueOrDefault<String>(
                                              functions
                                                  .convertirKilometrosYMetros(
                                                      getJsonField(
                                                direccionesItem,
                                                r'''$.placePrediction.distanceMeters''',
                                              ).toString()),
                                              '0',
                                            ) !=
                                            'nulo')
                                          Container(
                                            width: 72.71,
                                            height: 28.9,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .etiquetaPlaca,
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Text(
                                                valueOrDefault<String>(
                                                  functions
                                                      .convertirKilometrosYMetros(
                                                          getJsonField(
                                                    direccionesItem,
                                                    r'''$.placePrediction.distanceMeters''',
                                                  ).toString()),
                                                  '0',
                                                ),
                                                textAlign: TextAlign.center,
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.bold,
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
                                                      fontSize: 11.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.bold,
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
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
