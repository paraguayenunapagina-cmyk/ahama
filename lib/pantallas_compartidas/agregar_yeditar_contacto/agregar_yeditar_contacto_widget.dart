import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/conductor/usuario/bandera/bandera_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';
import 'agregar_yeditar_contacto_model.dart';
export 'agregar_yeditar_contacto_model.dart';

class AgregarYeditarContactoWidget extends StatefulWidget {
  const AgregarYeditarContactoWidget({
    super.key,
    this.indexNumero,
    this.dataNumero,
    this.fecha,
    this.telefono,
  });

  final int? indexNumero;
  final ContactosEmergenciaStruct? dataNumero;
  final DateTime? fecha;
  final String? telefono;

  @override
  State<AgregarYeditarContactoWidget> createState() =>
      _AgregarYeditarContactoWidgetState();
}

class _AgregarYeditarContactoWidgetState
    extends State<AgregarYeditarContactoWidget> {
  late AgregarYeditarContactoModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AgregarYeditarContactoModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      FFAppState().telefono = TelefonoStruct(
        bandera: widget.dataNumero?.telefono.bandera != null &&
                widget.dataNumero?.telefono.bandera != ''
            ? widget.dataNumero?.telefono.bandera
            : FFAppConstants.BanderaInicial,
        lada: widget.dataNumero?.telefono.lada != null &&
                widget.dataNumero?.telefono.lada != ''
            ? widget.dataNumero?.telefono.lada
            : FFAppConstants.ladaInicial,
        pais: widget.dataNumero?.telefono.pais != null &&
                widget.dataNumero?.telefono.pais != ''
            ? widget.dataNumero?.telefono.pais
            : FFAppConstants.paisInicial,
        telefonoSinLada:
            widget.dataNumero?.telefono.telefonoSinLada != null &&
                    widget.dataNumero?.telefono.telefonoSinLada != ''
                ? widget.dataNumero?.telefono.telefonoSinLada
                : '',
      );
      safeSetState(() {});
    });

    _model.nombrePersonaTextController ??=
        TextEditingController(text: widget.dataNumero?.nombre);
    _model.nombrePersonaFocusNode ??= FocusNode();

    _model.telefonoTextController ??=
        TextEditingController(text: widget.telefono);
    _model.telefonoFocusNode ??= FocusNode();

    _model.telefonoMask = MaskTextInputFormatter(mask: '#############');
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

    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          width: 100.0,
          height: MediaQuery.sizeOf(context).height * 1.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).fondosPrincipales,
            borderRadius: BorderRadius.only(),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 45.0, 20.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    FlutterFlowIconButton(
                      borderRadius: 999.0,
                      buttonSize: 40.0,
                      fillColor:
                          FlutterFlowTheme.of(context).colorBotonesSecundarios,
                      icon: Icon(
                        Icons.chevron_left_sharp,
                        color: FlutterFlowTheme.of(context).textosSecundarios,
                        size: 24.0,
                      ),
                      onPressed: () async {
                        Navigator.pop(context);
                      },
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            0.0,
                            0.0,
                            valueOrDefault<double>(
                              widget.indexNumero != null ? 0.0 : 25.0,
                              0.0,
                            ),
                            0.0),
                        child: Text(
                          FFLocalizations.of(context).getText(
                            'ouwjq9jf' /* Nuevo contacto */,
                          ),
                          textAlign: TextAlign.center,
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                font: GoogleFonts.inter(
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).textoPlaca,
                                fontSize: 14.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                        ),
                      ),
                    ),
                    if (widget.indexNumero != null)
                      FlutterFlowIconButton(
                        borderRadius: 999.0,
                        buttonSize: 40.0,
                        icon: Icon(
                          Icons.delete_outline,
                          color: FlutterFlowTheme.of(context).textosSecundarios,
                          size: 24.0,
                        ),
                        onPressed: () async {
                          await currentUserReference!.update({
                            ...mapToFirestore(
                              {
                                'contactos': FieldValue.arrayRemove([
                                  getContactosEmergenciaFirestoreData(
                                    updateContactosEmergenciaStruct(
                                      widget.dataNumero,
                                      clearUnsetFields: false,
                                    ),
                                    true,
                                  )
                                ]),
                              },
                            ),
                          });
                          Navigator.pop(context);
                        },
                      ),
                  ],
                ),
              ),
              Expanded(
                child: Form(
                  key: _model.formKey,
                  autovalidateMode: AutovalidateMode.disabled,
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Divider(
                          height: 30.0,
                          thickness: 1.0,
                          color: FlutterFlowTheme.of(context)
                              .colorBotonesSecundarios,
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 8.0, 0.0, 0.0),
                          child: Text(
                            FFLocalizations.of(context).getVariableText(
                              esText:
                                  'Los cambios solo se guardarán en la aplicación ${getRemoteConfigString('nombreApp')} y no afectarán a la lista de contactos de tu dispositivo',
                              enText:
                                  'The changes will only be saved in the ${getRemoteConfigString('nombreApp')} application and will not affect your device\'s contact list.',
                            ),
                            textAlign: TextAlign.start,
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.normal,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color:
                                      FlutterFlowTheme.of(context).textoPlaca,
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 45.0, 0.0, 0.0),
                          child: Container(
                            width: 100.0,
                            height: 59.1,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .primaryBackground,
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Expanded(
                                  child: Container(
                                    width: double.infinity,
                                    child: TextFormField(
                                      controller:
                                          _model.nombrePersonaTextController,
                                      focusNode: _model.nombrePersonaFocusNode,
                                      autofocus: false,
                                      autofillHints: [AutofillHints.name],
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        labelText:
                                            FFLocalizations.of(context).getText(
                                          'e4s0o401' /* Nombre de la persona de contac... */,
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
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryBackground,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .bordeEnfocado,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFFFDDCF),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFFFDDCF),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .fondosFields,
                                        contentPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                15.0, 25.0, 0.0, 25.0),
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
                                            fontSize: 14.0,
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
                                      validator: _model
                                          .nombrePersonaTextControllerValidator
                                          .asValidator(context),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 35.0, 0.0, 0.0),
                          child: Container(
                            width: 100.0,
                            height: 59.1,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).fondosFields,
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                  width: 65.1,
                                  height: 58.7,
                                  decoration: BoxDecoration(),
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      await showModalBottomSheet(
                                        isScrollControlled: true,
                                        backgroundColor: Colors.transparent,
                                        context: context,
                                        builder: (context) {
                                          return Padding(
                                            padding: MediaQuery.viewInsetsOf(
                                                context),
                                            child: BanderaWidget(),
                                          );
                                        },
                                      ).then((value) => safeSetState(() {}));
                                    },
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  5.0, 0.0, 0.0, 0.0),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(2.0),
                                            child: Image.network(
                                              valueOrDefault<String>(
                                                FFAppState()
                                                                .telefono
                                                                .bandera !=
                                                            ''
                                                    ? FFAppState()
                                                        .telefono
                                                        .bandera
                                                    : FFAppConstants
                                                        .BanderaInicial,
                                                'https://flagcdn.com/w80/co.png',
                                              ),
                                              width: 28.1,
                                              height: 21.0,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  2.0, 0.0, 0.0, 0.0),
                                          child: Icon(
                                            Icons.arrow_drop_down_sharp,
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            size: 15.0,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Flexible(
                                  child: Container(
                                    width: double.infinity,
                                    child: TextFormField(
                                      controller: _model.telefonoTextController,
                                      focusNode: _model.telefonoFocusNode,
                                      autofocus: false,
                                      autofillHints: [
                                        AutofillHints.telephoneNumber
                                      ],
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        labelText:
                                            FFLocalizations.of(context).getText(
                                          'xvg0n833' /* Número de teléfono */,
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
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .bordeEnfocado,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFFFDDCF),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFFFDDCF),
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .fondosFields,
                                        contentPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                15.0, 25.0, 0.0, 25.0),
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
                                            fontSize: 14.0,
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
                                      keyboardType: TextInputType.number,
                                      validator: _model
                                          .telefonoTextControllerValidator
                                          .asValidator(context),
                                      inputFormatters: [_model.telefonoMask],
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
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 40.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: FFButtonWidget(
                        onPressed: () async {
                          final firestoreBatch =
                              FirebaseFirestore.instance.batch();
                          try {
                            if (_model.formKey.currentState == null ||
                                !_model.formKey.currentState!.validate()) {
                              return;
                            }
                            if (widget.indexNumero != null) {
                              firestoreBatch.update(currentUserReference!, {
                                ...mapToFirestore(
                                  {
                                    'contactos': FieldValue.arrayRemove([
                                      getContactosEmergenciaFirestoreData(
                                        updateContactosEmergenciaStruct(
                                          widget.dataNumero,
                                          clearUnsetFields: false,
                                        ),
                                        true,
                                      )
                                    ]),
                                  },
                                ),
                              });
                              await Future.delayed(
                                Duration(
                                  milliseconds: 1000,
                                ),
                              );

                              firestoreBatch.update(currentUserReference!, {
                                ...mapToFirestore(
                                  {
                                    'contactos': FieldValue.arrayUnion([
                                      getContactosEmergenciaFirestoreData(
                                        createContactosEmergenciaStruct(
                                          nombre: _model
                                              .nombrePersonaTextController.text,
                                          telefono: createTelefonoStruct(
                                            bandera:
                                                FFAppState().telefono.bandera,
                                            lada: FFAppState().telefono.lada,
                                            pais: FFAppState().telefono.pais,
                                            telefonoSinLada: _model
                                                .telefonoTextController.text,
                                            clearUnsetFields: false,
                                          ),
                                          fecha: widget.fecha,
                                          clearUnsetFields: false,
                                        ),
                                        true,
                                      )
                                    ]),
                                  },
                                ),
                              });
                              Navigator.pop(context);
                              return;
                            } else {
                              firestoreBatch.update(currentUserReference!, {
                                ...mapToFirestore(
                                  {
                                    'contactos': FieldValue.arrayUnion([
                                      getContactosEmergenciaFirestoreData(
                                        createContactosEmergenciaStruct(
                                          nombre: _model
                                              .nombrePersonaTextController.text,
                                          telefono: createTelefonoStruct(
                                            bandera:
                                                FFAppState().telefono.bandera,
                                            lada: FFAppState().telefono.lada,
                                            pais: FFAppState().telefono.pais,
                                            telefonoSinLada: _model
                                                .telefonoTextController.text,
                                            clearUnsetFields: false,
                                          ),
                                          fecha: getCurrentTimestamp,
                                          clearUnsetFields: false,
                                        ),
                                        true,
                                      )
                                    ]),
                                  },
                                ),
                              });
                              Navigator.pop(context);
                              return;
                            }
                          } finally {
                            await firestoreBatch.commit();
                          }
                        },
                        text: FFLocalizations.of(context).getText(
                          'jo0b4jxh' /* Guardar */,
                        ),
                        options: FFButtonOptions(
                          height: 55.1,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          color:
                              FlutterFlowTheme.of(context).conectarydesconectar,
                          textStyle:
                              FlutterFlowTheme.of(context).titleSmall.override(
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
                          borderRadius: BorderRadius.circular(16.0),
                          hoverColor: FlutterFlowTheme.of(context)
                              .colorBotonesSinPresionar,
                          hoverTextColor:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
