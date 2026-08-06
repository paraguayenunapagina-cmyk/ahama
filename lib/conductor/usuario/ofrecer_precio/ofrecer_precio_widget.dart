import '/auth/firebase_auth/auth_util.dart';
import '/backend/schema/structs/index.dart';
import '/conductor/no_hay_conductores/no_hay_conductores_widget.dart';
import '/conductor/usuario/metodo_pago/metodo_pago_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pantallas_compartidas/verificacion_twilio/verificacion_twilio_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';
import 'ofrecer_precio_model.dart';
export 'ofrecer_precio_model.dart';

class OfrecerPrecioWidget extends StatefulWidget {
  const OfrecerPrecioWidget({
    super.key,
    this.precio,
    this.imagenesEnvio,
    required this.tipoEnvio,
  });

  final double? precio;
  final List<FFUploadedFile>? imagenesEnvio;
  final String? tipoEnvio;

  @override
  State<OfrecerPrecioWidget> createState() => _OfrecerPrecioWidgetState();
}

class _OfrecerPrecioWidgetState extends State<OfrecerPrecioWidget> {
  late OfrecerPrecioModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OfrecerPrecioModel());

    _model.precioTextController ??= TextEditingController(
        text: getRemoteConfigBool('negociacionPrecio') == true
            ? ''
            : '${getRemoteConfigString('ISO')}${functions.doubleAString(widget.precio!)}');
    _model.precioFocusNode ??= FocusNode();

    _model.precioMask = MaskTextInputFormatter(mask: '#######');
    _model.notaTextController ??= TextEditingController();
    _model.notaFocusNode ??= FocusNode();
    _model.notaFocusNode!.addListener(() => safeSetState(() {}));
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
      child: Container(
        height: 614.81,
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
                        getRemoteConfigBool('negociacionPrecio') == true
                            ? FFLocalizations.of(context).getVariableText(
                                esText: 'Ofrece tu tarifa',
                                enText: 'Offer your rate',
                              )
                            : FFLocalizations.of(context).getVariableText(
                                esText: 'Tarifa calculada',
                                enText: 'Rate calculated',
                              ),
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
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Form(
                      key: _model.formKey,
                      autovalidateMode: AutovalidateMode.disabled,
                      child: Container(
                        width: double.infinity,
                        child: TextFormField(
                          controller: _model.precioTextController,
                          focusNode: _model.precioFocusNode,
                          autofocus: true,
                          readOnly:
                              getRemoteConfigBool('negociacionPrecio') == false,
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
                                      .secondaryText,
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
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                font: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).primaryText,
                                fontSize: 30.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          validator: _model.precioTextControllerValidator
                              .asValidator(context),
                          inputFormatters: [_model.precioMask],
                        ),
                      ),
                    ),
                    Divider(
                      height: 15.0,
                      thickness: 1.0,
                      color:
                          FlutterFlowTheme.of(context).colorBotonesSecundarios,
                    ),
                    if ((getRemoteConfigBool('negociacionPrecio') == true) &&
                        (widget.precio != 0.0))
                      Text(
                        '${FFLocalizations.of(context).getVariableText(
                          esText: 'Tarifa sugerida ',
                          enText: 'Suggested rate ',
                        )}${getRemoteConfigString('currency')}${formatNumber(
                          widget.precio,
                          formatType: FormatType.custom,
                          format: '#,###',
                          locale: 'es',
                        )}',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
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
                              fontSize: 12.0,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                child: Container(
                  width: double.infinity,
                  height: 57.13,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).fondosPrincipales,
                  ),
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
                            child: MetodoPagoWidget(),
                          );
                        },
                      ).then((value) => safeSetState(() {}));
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: CachedNetworkImage(
                            fadeInDuration: Duration(milliseconds: 0),
                            fadeOutDuration: Duration(milliseconds: 0),
                            imageUrl: valueOrDefault<String>(
                              FFAppState().direcciones.metodoPagoSrc,
                              'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/movidi-ap6o1o/assets/vcjbr4rxnn67/Texto_del_p%C3%A1rrafo_(1).jpg',
                            ),
                            width: 21.19,
                            height: 23.8,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                10.0, 0.0, 0.0, 0.0),
                            child: Text(
                              '${FFLocalizations.of(context).getVariableText(
                                esText: 'Pago con ',
                                enText: 'Payment with ',
                              )}${FFLocalizations.of(context).languageCode == 'es' ? FFAppState().direcciones.metodo : ((FFAppState().direcciones.metodo == 'Efectivo') || (FFAppState().direcciones.metodo == 'efectivo') ? 'Cash' : FFAppState().direcciones.metodo)}',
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
                            ),
                          ),
                        ),
                        FlutterFlowIconButton(
                          borderRadius: 8.0,
                          buttonSize: 40.0,
                          icon: Icon(
                            Icons.navigate_next_sharp,
                            color:
                                FlutterFlowTheme.of(context).textosSecundarios,
                            size: 20.0,
                          ),
                          onPressed: () {
                            print('IconButton pressed ...');
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (widget.tipoEnvio == 'express')
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 0.0),
                  child: TextFormField(
                    controller: _model.notaTextController,
                    focusNode: _model.notaFocusNode,
                    autofocus: true,
                    textCapitalization: TextCapitalization.words,
                    obscureText: false,
                    decoration: InputDecoration(
                      labelText: FFLocalizations.of(context).getText(
                        'bd5vfzd6' /* Agrega una nota al servicio (o... */,
                      ),
                      labelStyle: FlutterFlowTheme.of(context)
                          .labelLarge
                          .override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                            color:
                                FlutterFlowTheme.of(context).textosSecundarios,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                      alignLabelWithHint: true,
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
                            color:
                                FlutterFlowTheme.of(context).textosSecundarios,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .fontStyle,
                          ),
                      errorStyle:
                          FlutterFlowTheme.of(context).bodyMedium.override(
                                font: GoogleFonts.inter(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).error,
                                fontSize: 12.0,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0x00000000),
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).bordeEnfocado,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).error,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).error,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      filled: true,
                      fillColor: FlutterFlowTheme.of(context).fondosFields,
                      contentPadding: EdgeInsetsDirectional.fromSTEB(
                          16.0, 16.0, 16.0, 16.0),
                    ),
                    style: FlutterFlowTheme.of(context).bodyLarge.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyLarge
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).textosSecundarios,
                          letterSpacing: 0.0,
                          fontWeight:
                              FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                        ),
                    maxLines: 9,
                    minLines: 5,
                    cursorColor: FlutterFlowTheme.of(context).primary,
                    validator:
                        _model.notaTextControllerValidator.asValidator(context),
                    inputFormatters: [
                      if (!isAndroid && !isiOS)
                        TextInputFormatter.withFunction((oldValue, newValue) {
                          return TextEditingValue(
                            selection: newValue.selection,
                            text: newValue.text
                                .toCapitalization(TextCapitalization.words),
                          );
                        }),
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
                            var _shouldSetState = false;
                            if (getRemoteConfigBool('verificacionConTwilio')) {
                              if (currentPhoneNumber != '') {
                                if (currentUserDocument!.telefono.verificado) {
                                  if (getRemoteConfigBool(
                                          'negociacionPrecio') ==
                                      true) {
                                    if (_model.formKey.currentState == null ||
                                        !_model.formKey.currentState!
                                            .validate()) {
                                      return;
                                    }
                                  }
                                  _model.solicitarServicioFinal1 =
                                      await actions.solicitarServicio(
                                    DireccionesStruct(
                                      coordenadasOrigen: FFAppState()
                                          .direcciones
                                          .coordenadasOrigen,
                                      coordenadasDestino: FFAppState()
                                          .direcciones
                                          .coordenadasDestino,
                                      direccionOrigen: FFAppState()
                                          .direcciones
                                          .direccionOrigen,
                                      direccionDestino: FFAppState()
                                          .direcciones
                                          .direccionDestino,
                                      metodo: FFAppState().direcciones.metodo,
                                      categoria:
                                          FFAppState().direcciones.categoria,
                                      tipoServicio: widget.tipoEnvio,
                                      nombreUsuario: currentUserDisplayName,
                                      telefonoUsuario: currentPhoneNumber,
                                      apellidoUsuario: valueOrDefault(
                                          currentUserDocument?.lastName, ''),
                                      correoUsuario: currentUserEmail,
                                      idUsuario: currentUserReference,
                                      fotoUsuario: currentUserPhoto,
                                      ratingUsuario:
                                          currentUserDocument?.calificacion,
                                      nota: widget.tipoEnvio == 'express'
                                          ? _model.notaTextController.text
                                          : FFAppState().direcciones.nota,
                                    ),
                                    getRemoteConfigBool('negociacionPrecio') ==
                                            true
                                        ? functions.convertirStringDouble(
                                            _model.precioTextController.text)
                                        : widget.precio!,
                                    TimesStruct(
                                      fechaBuscandoConductor:
                                          getCurrentTimestamp,
                                    ),
                                    FFAppState().direcciones.categoria,
                                    getRemoteConfigInt('radioNotificacion'),
                                    currentUserUid,
                                    widget.tipoEnvio!,
                                    widget.imagenesEnvio?.toList(),
                                    getRemoteConfigString('oneSignalAppId'),
                                    getRemoteConfigString(
                                        'restApiKeyOneSignal'),
                                    getRemoteConfigString('IdChannelOneSignal'),
                                    widget.tipoEnvio == 'express'
                                        ? 'Nuevo viaje disponible'
                                        : 'Nuevo servicio de paquetería',
                                    widget.tipoEnvio == 'express'
                                        ? 'New trip available'
                                        : 'New shipping service',
                                    widget.tipoEnvio == 'express'
                                        ? 'Toma el servicio antes de que otro conductor lo haga'
                                        : 'Toma el envío antes de que otro mensajero lo haga',
                                    widget.tipoEnvio == 'express'
                                        ? 'Take the service before another driver does'
                                        : 'Take the shipment before another courier does',
                                    FFAppConstants.iconoApp,
                                  );
                                  _shouldSetState = true;
                                  if (_model.solicitarServicioFinal1 ==
                                      'No hay conductores cercanos') {
                                    await showModalBottomSheet(
                                      isScrollControlled: true,
                                      backgroundColor: Colors.transparent,
                                      context: context,
                                      builder: (context) {
                                        return Padding(
                                          padding:
                                              MediaQuery.viewInsetsOf(context),
                                          child: NoHayConductoresWidget(),
                                        );
                                      },
                                    ).then((value) => safeSetState(() {}));

                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  } else if (_model.solicitarServicioFinal1 ==
                                      'Error: \$e') {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          FFLocalizations.of(context)
                                              .getVariableText(
                                            esText:
                                                'Error al solicitar viaje, intenta más tarde',
                                            enText:
                                                'Error requesting a ride, please try again later',
                                          ),
                                          style: TextStyle(
                                            color: FlutterFlowTheme.of(context)
                                                .textos,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14.0,
                                          ),
                                          textAlign: TextAlign.justify,
                                        ),
                                        duration: Duration(milliseconds: 2150),
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .colorBotonesSecundarios,
                                      ),
                                    );
                                    Navigator.pop(context);
                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  } else if (_model.solicitarServicioFinal1 ==
                                      'Éxito') {
                                    FFAppState().updateDireccionesStruct(
                                      (e) => e
                                        ..coordenadasOrigen = null
                                        ..coordenadasDestino = null
                                        ..direccionOrigen = null
                                        ..direccionDestino = null
                                        ..precio = null
                                        ..metodo = 'Efectivo'
                                        ..categoria = null
                                        ..tipoServicio = null
                                        ..nombreUsuario = null
                                        ..telefonoUsuario = null
                                        ..apellidoUsuario = null
                                        ..correoUsuario = null
                                        ..idUsuario = null
                                        ..fotoUsuario = null
                                        ..idconductor = null
                                        ..ratingUsuario = null
                                        ..zonaid = null
                                        ..categoriaId = null
                                        ..metodoPagoSrc =
                                            'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/movidi-ap6o1o/assets/vcjbr4rxnn67/Texto_del_p%C3%A1rrafo_(1).jpg',
                                    );
                                    Navigator.pop(context);

                                    context.goNamed(
                                      EsperandoServicioWidget.routeName,
                                      queryParameters: {
                                        'servicio': serializeParam(
                                          functions.convertirDocRefServicio(
                                              currentUserUid),
                                          ParamType.DocumentReference,
                                        ),
                                      }.withoutNulls,
                                    );

                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  } else {
                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  }
                                } else {
                                  await showModalBottomSheet(
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    enableDrag: false,
                                    context: context,
                                    builder: (context) {
                                      return Padding(
                                        padding:
                                            MediaQuery.viewInsetsOf(context),
                                        child: VerificacionTwilioWidget(
                                          modo: 'verificación',
                                        ),
                                      );
                                    },
                                  ).then((value) => safeSetState(() {}));

                                  if (_shouldSetState) safeSetState(() {});
                                  return;
                                }
                              } else {
                                await showModalBottomSheet(
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  enableDrag: false,
                                  context: context,
                                  builder: (context) {
                                    return Padding(
                                      padding: MediaQuery.viewInsetsOf(context),
                                      child: VerificacionTwilioWidget(
                                        modo: 'registro',
                                      ),
                                    );
                                  },
                                ).then((value) => safeSetState(() {}));

                                if (_shouldSetState) safeSetState(() {});
                                return;
                              }
                            } else {
                              if (currentPhoneNumber != '') {
                                if (getRemoteConfigBool('negociacionPrecio') ==
                                    true) {
                                  if (_model.formKey.currentState == null ||
                                      !_model.formKey.currentState!
                                          .validate()) {
                                    return;
                                  }
                                }
                                _model.solicitarServicioFinal2 =
                                    await actions.solicitarServicio(
                                  DireccionesStruct(
                                    coordenadasOrigen: FFAppState()
                                        .direcciones
                                        .coordenadasOrigen,
                                    coordenadasDestino: FFAppState()
                                        .direcciones
                                        .coordenadasDestino,
                                    direccionOrigen: FFAppState()
                                        .direcciones
                                        .direccionOrigen,
                                    direccionDestino: FFAppState()
                                        .direcciones
                                        .direccionDestino,
                                    metodo: FFAppState().direcciones.metodo,
                                    categoria:
                                        FFAppState().direcciones.categoria,
                                    tipoServicio: widget.tipoEnvio,
                                    nombreUsuario: currentUserDisplayName,
                                    telefonoUsuario: currentPhoneNumber,
                                    apellidoUsuario: valueOrDefault(
                                        currentUserDocument?.lastName, ''),
                                    correoUsuario: currentUserEmail,
                                    idUsuario: currentUserReference,
                                    fotoUsuario: currentUserPhoto,
                                    ratingUsuario:
                                        currentUserDocument?.calificacion,
                                    nota: widget.tipoEnvio == 'express'
                                        ? _model.notaTextController.text
                                        : FFAppState().direcciones.nota,
                                  ),
                                  getRemoteConfigBool('negociacionPrecio') ==
                                          true
                                      ? functions.convertirStringDouble(
                                          _model.precioTextController.text)
                                      : widget.precio!,
                                  TimesStruct(
                                    fechaBuscandoConductor: getCurrentTimestamp,
                                  ),
                                  FFAppState().direcciones.categoria,
                                  getRemoteConfigInt('radioNotificacion'),
                                  currentUserUid,
                                  widget.tipoEnvio!,
                                  widget.imagenesEnvio?.toList(),
                                  getRemoteConfigString('oneSignalAppId'),
                                  getRemoteConfigString('restApiKeyOneSignal'),
                                  getRemoteConfigString('IdChannelOneSignal'),
                                  widget.tipoEnvio == 'express'
                                      ? 'Nuevo viaje disponible'
                                      : 'Nuevo servicio de paquetería',
                                  widget.tipoEnvio == 'express'
                                      ? 'New trip available'
                                      : 'New shipping service',
                                  widget.tipoEnvio == 'express'
                                      ? 'Toma el servicio antes de que otro conductor lo haga'
                                      : 'Toma el envío antes de que otro mensajero lo haga',
                                  widget.tipoEnvio == 'express'
                                      ? 'Take the service before another driver does'
                                      : 'Take the shipment before another courier does',
                                  FFAppConstants.iconoApp,
                                );
                                _shouldSetState = true;
                                if (_model.solicitarServicioFinal2 ==
                                    'No hay conductores cercanos') {
                                  await showModalBottomSheet(
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    context: context,
                                    builder: (context) {
                                      return Padding(
                                        padding:
                                            MediaQuery.viewInsetsOf(context),
                                        child: NoHayConductoresWidget(),
                                      );
                                    },
                                  ).then((value) => safeSetState(() {}));

                                  if (_shouldSetState) safeSetState(() {});
                                  return;
                                } else if (_model.solicitarServicioFinal2 ==
                                    'Error: \$e') {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        FFLocalizations.of(context)
                                            .getVariableText(
                                          esText:
                                              'Error al solicitar viaje, intenta más tarde',
                                          enText:
                                              'Error requesting a ride, please try again later',
                                        ),
                                        style: TextStyle(
                                          color: FlutterFlowTheme.of(context)
                                              .textos,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14.0,
                                        ),
                                        textAlign: TextAlign.justify,
                                      ),
                                      duration: Duration(milliseconds: 2150),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context)
                                              .colorBotonesSecundarios,
                                    ),
                                  );
                                  Navigator.pop(context);
                                  if (_shouldSetState) safeSetState(() {});
                                  return;
                                } else if (_model.solicitarServicioFinal2 ==
                                    'Éxito') {
                                  FFAppState().updateDireccionesStruct(
                                    (e) => e
                                      ..coordenadasOrigen = null
                                      ..coordenadasDestino = null
                                      ..direccionOrigen = null
                                      ..direccionDestino = null
                                      ..precio = null
                                      ..metodo = 'Efectivo'
                                      ..categoria = null
                                      ..tipoServicio = null
                                      ..nombreUsuario = null
                                      ..telefonoUsuario = null
                                      ..apellidoUsuario = null
                                      ..correoUsuario = null
                                      ..idUsuario = null
                                      ..fotoUsuario = null
                                      ..idconductor = null
                                      ..ratingUsuario = null
                                      ..zonaid = null
                                      ..categoriaId = null
                                      ..metodoPagoSrc =
                                          'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/movidi-ap6o1o/assets/vcjbr4rxnn67/Texto_del_p%C3%A1rrafo_(1).jpg',
                                  );
                                  Navigator.pop(context);

                                  context.goNamed(
                                    EsperandoServicioWidget.routeName,
                                    queryParameters: {
                                      'servicio': serializeParam(
                                        functions.convertirDocRefServicio(
                                            currentUserUid),
                                        ParamType.DocumentReference,
                                      ),
                                    }.withoutNulls,
                                  );

                                  if (_shouldSetState) safeSetState(() {});
                                  return;
                                } else {
                                  if (_shouldSetState) safeSetState(() {});
                                  return;
                                }
                              } else {
                                await showModalBottomSheet(
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  enableDrag: false,
                                  context: context,
                                  builder: (context) {
                                    return Padding(
                                      padding: MediaQuery.viewInsetsOf(context),
                                      child: VerificacionTwilioWidget(
                                        modo: 'registro',
                                      ),
                                    );
                                  },
                                ).then((value) => safeSetState(() {}));

                                if (_shouldSetState) safeSetState(() {});
                                return;
                              }
                            }

                            if (_shouldSetState) safeSetState(() {});
                          },
                          text: FFLocalizations.of(context).getText(
                            'pzq2j1vz' /* Solicitar servicio */,
                          ),
                          options: FFButtonOptions(
                            height: 61.32,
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
                            borderRadius: BorderRadius.circular(24.0),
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
      ),
    );
  }
}
