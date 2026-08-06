import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'ofertar_model.dart';
export 'ofertar_model.dart';

class OfertarWidget extends StatefulWidget {
  const OfertarWidget({
    super.key,
    required this.ref,
  });

  final ServiciosRecord? ref;

  @override
  State<OfertarWidget> createState() => _OfertarWidgetState();
}

class _OfertarWidgetState extends State<OfertarWidget> {
  late OfertarModel _model;

  LatLng? currentUserLocationValue;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OfertarModel());

    _model.ofertaConductorTextController ??= TextEditingController(
        text: functions.validarOferta(widget.ref!, currentUserReference!)
            ? widget.ref?.contraofertas
                .where((e) => e.id?.id == currentUserReference?.id)
                .toList()
                .firstOrNull
                ?.valor
                .toString()
            : '');
    _model.ofertaConductorFocusNode ??= FocusNode();

    _model.ofertaConductorMask = MaskTextInputFormatter(mask: '#######');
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
      child: Container(
        height: 403.89,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).fondosPrincipales,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20.0),
            topRight: Radius.circular(20.0),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 40.0, 16.0, 10.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FlutterFlowIconButton(
                    borderRadius: 999.0,
                    buttonSize: 40.0,
                    fillColor:
                        FlutterFlowTheme.of(context).colorBotonesSecundarios,
                    icon: Icon(
                      Icons.close_rounded,
                      color: FlutterFlowTheme.of(context).textosSecundarios,
                      size: 24.0,
                    ),
                    onPressed: () async {
                      Navigator.pop(context);
                    },
                  ),
                  Expanded(
                    child: Text(
                      functions.validarOferta(
                              widget.ref!, currentUserReference!)
                          ? FFLocalizations.of(context).getVariableText(
                              esText: 'Editar oferta',
                              enText: 'Edit offer',
                            )
                          : FFLocalizations.of(context).getVariableText(
                              esText: 'Contraoferta un precio',
                              enText: 'Counteroffer a price',
                            ),
                      textAlign: TextAlign.center,
                      style:
                          FlutterFlowTheme.of(context).headlineSmall.override(
                                font: GoogleFonts.interTight(
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).textoPlaca,
                                fontSize: 18.0,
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
              padding: EdgeInsetsDirectional.fromSTEB(30.0, 15.0, 30.0, 15.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Form(
                    key: _model.formKey,
                    autovalidateMode: AutovalidateMode.disabled,
                    child: Container(
                      width: double.infinity,
                      child: TextFormField(
                        controller: _model.ofertaConductorTextController,
                        focusNode: _model.ofertaConductorFocusNode,
                        autofocus: true,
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
                                color: FlutterFlowTheme.of(context).textoPlaca,
                                fontSize: 25.0,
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
                            borderRadius: BorderRadius.circular(0.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.2,
                            ),
                            borderRadius: BorderRadius.circular(0.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.2,
                            ),
                            borderRadius: BorderRadius.circular(0.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.2,
                            ),
                            borderRadius: BorderRadius.circular(0.0),
                          ),
                          filled: true,
                          fillColor:
                              FlutterFlowTheme.of(context).fondosPrincipales,
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.inter(
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context).textoPlaca,
                              fontSize: 25.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        validator: _model.ofertaConductorTextControllerValidator
                            .asValidator(context),
                        inputFormatters: [_model.ofertaConductorMask],
                      ),
                    ),
                  ),
                  Divider(
                    thickness: 1.0,
                    color: FlutterFlowTheme.of(context).colorBotonesSecundarios,
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 0.0),
              child: Container(
                width: double.infinity,
                height: 63.39,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: FFButtonWidget(
                        onPressed: () async {
                          currentUserLocationValue =
                              await getCurrentUserLocation(
                                  defaultLocation: LatLng(0.0, 0.0));
                          var _shouldSetState = false;
                          if (_model.formKey.currentState == null ||
                              !_model.formKey.currentState!.validate()) {
                            return;
                          }
                          await actions.sendOneSignalNotification(
                            getRemoteConfigString('oneSignalAppId'),
                            getRemoteConfigString('restApiKeyOneSignal'),
                            getRemoteConfigString('IdChannelOneSignal'),
                            'Recibiste una oferta',
                            widget.ref?.serviceInfo.tipoServicio == 'express'
                                ? 'Un conductor te ha realizado una propuesta de precio'
                                : 'Un mensajero te ha realizado una propuesta de precio',
                            widget.ref!.serviceInfo.idUsuario!.id,
                            'usuario',
                            'notificacionnormal.wav',
                            'unSoloUsuario',
                          );
                          if (functions.validarOferta(
                              widget.ref!, currentUserReference!)) {
                            _model.editarOferta =
                                await actions.editarPrecioContraoferta(
                              widget.ref!.reference,
                              currentUserReference!,
                              double.parse(
                                  _model.ofertaConductorTextController.text),
                            );
                            _shouldSetState = true;
                            if (_model.editarOferta!) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    FFLocalizations.of(context).getVariableText(
                                      esText: 'Oferta editada y enviada',
                                      enText: 'Offer edited and sent',
                                    ),
                                    style: TextStyle(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.0,
                                    ),
                                  ),
                                  duration: Duration(milliseconds: 1950),
                                  backgroundColor: Color(0xFF20AE6D),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    FFLocalizations.of(context).getVariableText(
                                      esText: 'Error al editar tu oferta',
                                      enText: 'Error editing your offer',
                                    ),
                                    style: TextStyle(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.0,
                                    ),
                                  ),
                                  duration: Duration(milliseconds: 1950),
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).error,
                                ),
                              );
                            }

                            Navigator.pop(context);
                            if (_shouldSetState) safeSetState(() {});
                            return;
                          } else {
                            await widget.ref!.reference.update({
                              ...mapToFirestore(
                                {
                                  'contraofertas': FieldValue.arrayUnion([
                                    getContraofertasFirestoreData(
                                      createContraofertasStruct(
                                        id: currentUserReference,
                                        valor: functions.convertirStringDouble(
                                            _model.ofertaConductorTextController
                                                .text),
                                        fecha: getCurrentTimestamp.toString(),
                                        infoConductor: createInfoRegistroStruct(
                                          perfil: currentUserDocument
                                              ?.infoConductor.perfil,
                                          vehiculo: currentUserDocument
                                              ?.infoConductor.vehiculo,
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
                                          nombre: currentUserDisplayName,
                                          apellido: valueOrDefault(
                                              currentUserDocument?.lastName,
                                              ''),
                                          telefono: currentPhoneNumber,
                                          clearUnsetFields: false,
                                        ),
                                        coordenadas: currentUserLocationValue,
                                        nombre: currentUserDisplayName,
                                        ratingConductor:
                                            updateCalificacionStruct(
                                          currentUserDocument
                                              ?.infoConductor.calificacion,
                                          clearUnsetFields: false,
                                        ),
                                        clearUnsetFields: false,
                                      ),
                                      true,
                                    )
                                  ]),
                                },
                              ),
                            });
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  FFLocalizations.of(context).getVariableText(
                                    esText: 'Oferta enviada',
                                    enText: 'Offer sent',
                                  ),
                                  style: TextStyle(
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    fontSize: 14.0,
                                  ),
                                ),
                                duration: Duration(milliseconds: 1850),
                                backgroundColor: Color(0xFF17B76D),
                              ),
                            );
                            if (_shouldSetState) safeSetState(() {});
                            return;
                          }

                          if (_shouldSetState) safeSetState(() {});
                        },
                        text: FFLocalizations.of(context).getText(
                          'wfl8l87i' /* Enviar oferta */,
                        ),
                        options: FFButtonOptions(
                          height: 54.55,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          color: FlutterFlowTheme.of(context)
                              .colorBotonesSinPresionar,
                          textStyle:
                              FlutterFlowTheme.of(context).titleSmall.override(
                                    font: GoogleFonts.interTight(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).textos,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                          elevation: 0.0,
                          borderRadius: BorderRadius.circular(20.0),
                          hoverColor:
                              FlutterFlowTheme.of(context).botonesPresionado,
                          hoverTextColor: FlutterFlowTheme.of(context).textos,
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
    );
  }
}
