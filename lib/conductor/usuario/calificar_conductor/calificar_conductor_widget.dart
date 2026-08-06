import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'calificar_conductor_model.dart';
export 'calificar_conductor_model.dart';

class CalificarConductorWidget extends StatefulWidget {
  const CalificarConductorWidget({
    super.key,
    required this.calificacionRef,
    this.servicio,
  });

  final DocumentReference? calificacionRef;
  final ServiciosRecord? servicio;

  @override
  State<CalificarConductorWidget> createState() =>
      _CalificarConductorWidgetState();
}

class _CalificarConductorWidgetState extends State<CalificarConductorWidget> {
  late CalificarConductorModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CalificarConductorModel());

    _model.comentarioRepartidorTextController ??= TextEditingController();
    _model.comentarioRepartidorFocusNode ??= FocusNode();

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
      child: StreamBuilder<ServiciosHistorialRecord>(
        stream: _model.servicio(
          requestFn: () => ServiciosHistorialRecord.getDocument(
              functions.convertirDocRefCalificacion(widget.calificacionRef!)),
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

          final containerServiciosHistorialRecord = snapshot.data!;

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
                        EdgeInsetsDirectional.fromSTEB(20.0, 30.0, 20.0, 0.0),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Align(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  10.0, 30.0, 0.0, 0.0),
                              child: Container(
                                width: 50.0,
                                height: 50.0,
                                clipBehavior: Clip.antiAlias,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: CachedNetworkImage(
                                  fadeInDuration: Duration(milliseconds: 0),
                                  fadeOutDuration: Duration(milliseconds: 0),
                                  imageUrl: valueOrDefault<String>(
                                    containerServiciosHistorialRecord
                                        .dataConductor.perfil,
                                    'https://firebasestorage.googleapis.com/v0/b/apphive-inc.appspot.com/o/usersmedia%2F8hcdJty348FERcN69uWsgq?alt=media&token=8b12104e-9dc8-456b-a5c1-6bc8c5235250',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                15.0, 10.0, 15.0, 0.0),
                            child: Text(
                              containerServiciosHistorialRecord
                                          .serviceInfo.tipoServicio ==
                                      'express'
                                  ? '${FFLocalizations.of(context).getVariableText(
                                      esText: '¿Como estuvo el viaje con ',
                                      enText:
                                          'What did you think of the trip with',
                                    )}${containerServiciosHistorialRecord.dataConductor.nombre} ${containerServiciosHistorialRecord.dataConductor.apellido}${FFLocalizations.of(context).getVariableText(
                                      esText: '?',
                                      enText: '',
                                    )}'
                                  : FFLocalizations.of(context).getVariableText(
                                      esText:
                                          '¿Qué te pareció el servicio de ${containerServiciosHistorialRecord.dataConductor.nombre} ${containerServiciosHistorialRecord.dataConductor.apellido}?',
                                      enText:
                                          'What did you think of ${containerServiciosHistorialRecord.dataConductor.nombre} ${containerServiciosHistorialRecord.dataConductor.apellido}´s service?',
                                    ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color:
                                        FlutterFlowTheme.of(context).textoPlaca,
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
                            padding: EdgeInsetsDirectional.fromSTEB(
                                15.0, 15.0, 0.0, 0.0),
                            child: RatingBar.builder(
                              onRatingUpdate: (newValue) => safeSetState(() =>
                                  _model.ratingBarRepartidorValue = newValue),
                              itemBuilder: (context, index) => Icon(
                                Icons.star_rounded,
                                color: Color(0xFFF78E04),
                              ),
                              direction: Axis.horizontal,
                              initialRating: _model.ratingBarRepartidorValue ??=
                                  0.0,
                              unratedColor: Color(0xFFE1F2FF),
                              itemCount: 5,
                              itemSize: 28.0,
                              glowColor: Color(0xFFF78E04),
                            ),
                          ),
                          Divider(
                            height: 50.0,
                            thickness: 1.0,
                            indent: 15.0,
                            endIndent: 15.0,
                            color: FlutterFlowTheme.of(context)
                                .colorBotonesSecundarios,
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                15.0, 10.0, 15.0, 0.0),
                            child: Text(
                              FFLocalizations.of(context).getText(
                                'zn4d7aa7' /* Deja una opinión del servicio */,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color:
                                        FlutterFlowTheme.of(context).textoPlaca,
                                    fontSize: 15.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                          Form(
                            key: _model.formKey,
                            autovalidateMode: AutovalidateMode.disabled,
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  10.0, 18.0, 15.0, 0.0),
                              child: Container(
                                width: 200.0,
                                child: TextFormField(
                                  controller:
                                      _model.comentarioRepartidorTextController,
                                  focusNode:
                                      _model.comentarioRepartidorFocusNode,
                                  autofocus: false,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    isDense: true,
                                    labelStyle: FlutterFlowTheme.of(context)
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
                                          color: FlutterFlowTheme.of(context)
                                              .textosSecundarios,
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
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0x00000000),
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(16.0),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: FlutterFlowTheme.of(context)
                                            .bordeEnfocado,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(16.0),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(16.0),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(16.0),
                                    ),
                                    filled: true,
                                    fillColor: FlutterFlowTheme.of(context)
                                        .fondosFields,
                                    contentPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                            15.0, 40.0, 0.0, 40.0),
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
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  maxLines: 2,
                                  minLines: 2,
                                  maxLength: 250,
                                  cursorColor:
                                      FlutterFlowTheme.of(context).primaryText,
                                  validator: _model
                                      .comentarioRepartidorTextControllerValidator
                                      .asValidator(context),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 20.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: FFButtonWidget(
                          onPressed: () async {
                            var _shouldSetState = false;
                            if (_model.formKey.currentState == null ||
                                !_model.formKey.currentState!.validate()) {
                              return;
                            }
                            _model.terminarServicioS =
                                await actions.procesarCalificacionTransporte(
                              widget.servicio,
                              'pasajero',
                              _model.ratingBarRepartidorValue!.round(),
                              _model.comentarioRepartidorTextController.text,
                              getRemoteConfigInt('porcentajeServicios')
                                  .toDouble(),
                              functions.convertirDocCalificacionString(
                                  widget.calificacionRef!),
                              containerServiciosHistorialRecord.idconductor,
                              currentUserDisplayName,
                              FFDevEnvironmentValues().apiMaps,
                            );
                            _shouldSetState = true;
                            if (_model.terminarServicioS!) {
                              await actions.sendOneSignalNotification(
                                getRemoteConfigString('oneSignalAppId'),
                                getRemoteConfigString('restApiKeyOneSignal'),
                                getRemoteConfigString('IdChannelOneSignal'),
                                'Te han calificado',
                                'Un cliente calificó tu servicio con ${_model.ratingBarRepartidorValue?.toString()} estrellas',
                                containerServiciosHistorialRecord
                                    .idconductor!.id,
                                'usuario',
                                'notificacionnormal.wav',
                                'unSoloUsuario',
                              );
                              safeSetState(() {
                                _model.comentarioRepartidorTextController
                                    ?.clear();
                              });
                              safeSetState(() {
                                _model.ratingBarRepartidorValue = 0.0;
                              });
                              Navigator.pop(context);
                              if (_shouldSetState) safeSetState(() {});
                              return;
                            } else {
                              if (_shouldSetState) safeSetState(() {});
                              return;
                            }

                            if (_shouldSetState) safeSetState(() {});
                          },
                          text: FFLocalizations.of(context).getText(
                            '0knz8lcw' /* Continuar */,
                          ),
                          options: FFButtonOptions(
                            width: 278.8,
                            height: 56.0,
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
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).textos,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                            elevation: 0.0,
                            borderRadius: BorderRadius.circular(22.0),
                            hoverColor:
                                FlutterFlowTheme.of(context).botonesPresionado,
                            hoverTextColor: FlutterFlowTheme.of(context).textos,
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
      ),
    );
  }
}
