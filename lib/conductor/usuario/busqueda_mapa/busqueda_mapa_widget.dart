import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'busqueda_mapa_model.dart';
export 'busqueda_mapa_model.dart';

class BusquedaMapaWidget extends StatefulWidget {
  const BusquedaMapaWidget({
    super.key,
    required this.tipoBusqueda,
    required this.modalidad,
  });

  final String? tipoBusqueda;
  final String? modalidad;

  @override
  State<BusquedaMapaWidget> createState() => _BusquedaMapaWidgetState();
}

class _BusquedaMapaWidgetState extends State<BusquedaMapaWidget> {
  late BusquedaMapaModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BusquedaMapaModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ZonasRecord>>(
      stream: FFAppState().zonas(
        requestFn: () => queryZonasRecord(),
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
        List<ZonasRecord> containerZonasRecordList = snapshot.data!;

        return Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).fondosPrincipales,
          ),
          child: Stack(
            children: [
              Container(
                width: double.infinity,
                height: double.infinity,
                child: custom_widgets.MapaBusqueda(
                  width: double.infinity,
                  height: double.infinity,
                  colorMarcador: Color(0xFF0E7BF0),
                  zoom: 18.0,
                  colorBoton: FlutterFlowTheme.of(context).accent2,
                  tipoBusqueda: widget.tipoBusqueda!,
                  zonasDocs: containerZonasRecordList,
                  polygonColor: FlutterFlowTheme.of(context).primary,
                  darkMode: Theme.of(context).brightness == Brightness.dark,
                  detallesUbicacion:
                      (posicion, direccion, zoneId, isInZone) async {
                    _model.posicion = posicion;
                    _model.direccion = direccion;
                    _model.zoneId = zoneId;
                    _model.zonaHabilitada = isInZone!;
                    safeSetState(() {});
                  },
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: double.infinity,
                      height: 100.0,
                      decoration: BoxDecoration(),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            20.0, 45.0, 20.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            FlutterFlowIconButton(
                              borderRadius: 900.0,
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
                          ],
                        ),
                      ),
                    ),
                    if (_model.zonaHabilitada)
                      Container(
                        width: double.infinity,
                        height: 100.0,
                        decoration: BoxDecoration(),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              20.0, 0.0, 20.0, 0.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              FFButtonWidget(
                                onPressed: () async {
                                  if (widget.tipoBusqueda == 'origen') {
                                    FFAppState().updateDireccionesStruct(
                                      (e) => e
                                        ..coordenadasOrigen = _model.posicion
                                        ..direccionOrigen = _model.direccion
                                        ..zonaid = _model.zoneId,
                                    );
                                    FFAppState().update(() {});
                                  } else {
                                    FFAppState().updateDireccionesStruct(
                                      (e) => e
                                        ..coordenadasDestino = _model.posicion
                                        ..direccionDestino = _model.direccion,
                                    );
                                    safeSetState(() {});
                                  }

                                  await actions.cerrarDosBottomSheets(
                                    context,
                                  );
                                },
                                text: FFLocalizations.of(context).getText(
                                  '1o4fd4v7' /* Continuar */,
                                ),
                                options: FFButtonOptions(
                                  width: 327.1,
                                  height: 58.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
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
                                        color: Colors.white,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                  elevation: 0.0,
                                  borderSide: BorderSide(
                                    color: Colors.transparent,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(24.0),
                                  hoverColor: FlutterFlowTheme.of(context)
                                      .botonesPresionado,
                                  hoverTextColor: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
