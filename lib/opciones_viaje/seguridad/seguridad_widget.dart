import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'seguridad_model.dart';
export 'seguridad_model.dart';

class SeguridadWidget extends StatefulWidget {
  const SeguridadWidget({
    super.key,
    required this.servicio,
  });

  final ServiciosRecord? servicio;

  @override
  State<SeguridadWidget> createState() => _SeguridadWidgetState();
}

class _SeguridadWidgetState extends State<SeguridadWidget> {
  late SeguridadModel _model;

  LatLng? currentUserLocationValue;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SeguridadModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          width: 100.0,
          height: 348.4,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).fondosPrincipales,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(25.0),
              topRight: Radius.circular(25.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(20.0, 25.0, 20.0, 15.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 50.0, 0.0),
                  child: Text(
                    FFLocalizations.of(context).getText(
                      'olhxoejf' /* Opciones de seguridad */,
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).textoPlaca,
                          fontSize: 22.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.bold,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ),
                Divider(
                  height: 30.0,
                  thickness: 1.0,
                  color: FlutterFlowTheme.of(context).colorBotonesSecundarios,
                ),
                Container(
                  decoration: BoxDecoration(),
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          if ((widget.servicio?.idconductor?.id !=
                                  currentUserReference?.id) &&
                              (widget.servicio?.serviceInfo.tipoServicio ==
                                  'express'))
                            Expanded(
                              child: Builder(
                                builder: (context) => Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 15.0, 0.0, 16.0),
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      Navigator.pop(context);
                                      await Share.share(
                                        '${FFLocalizations.of(context).getVariableText(
                                          esText:
                                              'Hola, puedes seguir mi viaje en ${getRemoteConfigString('nombreApp')} desde el siguiente enlace ',
                                          enText:
                                              'Hello, you can follow my trip on  ${getRemoteConfigString('nombreApp')} from the following link ',
                                        )}${'${FFAppConstants.dominio}sharetrip?service=${widget.servicio?.reference.id}'}',
                                        sharePositionOrigin:
                                            getWidgetBoundingBox(context),
                                      );
                                    },
                                    text: FFLocalizations.of(context).getText(
                                      '0t7ys8sc' /* Compartir viaje */,
                                    ),
                                    icon: Icon(
                                      Icons.link_rounded,
                                      size: 15.0,
                                    ),
                                    options: FFButtonOptions(
                                      width: 116.2,
                                      height: 80.21,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 0.0),
                                      iconAlignment: IconAlignment.start,
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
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
                                                .textoPlaca,
                                            fontSize: 14.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                      elevation: 0.0,
                                      borderSide: BorderSide(
                                        color: Colors.transparent,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(16.0),
                                      hoverColor: Color(0xA3F4F4F4),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  valueOrDefault<double>(
                                    widget.servicio?.idconductor?.id ==
                                            currentUserReference?.id
                                        ? 0.0
                                        : 5.0,
                                    0.0,
                                  ),
                                  15.0,
                                  0.0,
                                  16.0),
                              child: FFButtonWidget(
                                onPressed: () async {
                                  await launchURL(
                                      'https://api.whatsapp.com/send?phone=${getRemoteConfigString('numeroSoporte')}');
                                },
                                text: FFLocalizations.of(context).getText(
                                  'v5638b2k' /* Contactar a soporte */,
                                ),
                                icon: FaIcon(
                                  FontAwesomeIcons.whatsapp,
                                  size: 15.0,
                                ),
                                options: FFButtonOptions(
                                  width: 116.2,
                                  height: 80.2,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  iconAlignment: IconAlignment.start,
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
                                            .textoPlaca,
                                        fontSize: 14.0,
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
                                  borderRadius: BorderRadius.circular(16.0),
                                  hoverColor: Color(0xA3F4F4F4),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (widget.servicio?.serviceInfo.tipoServicio ==
                          'express')
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 5.0, 16.0),
                                child: FFButtonWidget(
                                  onPressed: () async {
                                    currentUserLocationValue =
                                        await getCurrentUserLocation(
                                            defaultLocation: LatLng(0.0, 0.0));
                                    var _shouldSetState = false;
                                    if (widget.servicio?.emergencia.fecha !=
                                        null) {
                                      if (_shouldSetState) safeSetState(() {});
                                      return;
                                    }

                                    _model.direccion =
                                        await actions.obtenerDireccionExacta(
                                      currentUserLocationValue!,
                                      FFDevEnvironmentValues().apiMaps,
                                    );
                                    _shouldSetState = true;

                                    await widget.servicio!.reference
                                        .update(createServiciosRecordData(
                                      emergencia: createEmergenciaStruct(
                                        coordenadas: currentUserLocationValue,
                                        direccion: _model.direccion,
                                        reporte: 'pasajero',
                                        fecha: getCurrentTimestamp,
                                        clearUnsetFields: false,
                                      ),
                                    ));
                                    await actions.sendOneSignalNotification(
                                      getRemoteConfigString('oneSignalAppId'),
                                      getRemoteConfigString(
                                          'restApiKeyOneSignal'),
                                      getRemoteConfigString(
                                          'IdChannelOneSignal'),
                                      'Emergencia reportada',
                                      'Un pasajero ha reportado una emergencia, ingresa a la aplicación para más información',
                                      false.toString(),
                                      'usuario',
                                      'notificacionnormal.wav',
                                      'admins',
                                    );
                                    Navigator.pop(context);
                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                    if (_shouldSetState) safeSetState(() {});
                                  },
                                  text: widget.servicio?.emergencia.fecha !=
                                          null
                                      ? FFLocalizations.of(context)
                                          .getVariableText(
                                          esText: 'Emergencia notificada',
                                          enText: 'Emergency notified',
                                        )
                                      : FFLocalizations.of(context)
                                          .getVariableText(
                                          esText: 'Notificar S.O.S',
                                          enText: 'Notify S.O.S.',
                                        ),
                                  icon: Icon(
                                    Icons.health_and_safety_outlined,
                                    size: 15.0,
                                  ),
                                  options: FFButtonOptions(
                                    width: 116.2,
                                    height: 80.2,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    iconAlignment: IconAlignment.start,
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color: FlutterFlowTheme.of(context).error,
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
                                          fontSize: 18.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                    elevation: 0.0,
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(16.0),
                                    hoverColor: Color(0xFFFD0D1D),
                                    hoverTextColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
