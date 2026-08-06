import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/chat/chat_box/chat_box_widget.dart';
import '/chat/mensajes_predeterminados/mensajes_predeterminados_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chat_screen_model.dart';
export 'chat_screen_model.dart';

class ChatScreenWidget extends StatefulWidget {
  const ChatScreenWidget({
    super.key,
    required this.servicio,
  });

  final DocumentReference? servicio;

  @override
  State<ChatScreenWidget> createState() => _ChatScreenWidgetState();
}

class _ChatScreenWidgetState extends State<ChatScreenWidget> {
  late ChatScreenModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChatScreenModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _model.listViewController?.animateTo(
        _model.listViewController!.position.maxScrollExtent,
        duration: Duration(milliseconds: 5),
        curve: Curves.ease,
      );
    });

    _model.mensajeTextController ??= TextEditingController();
    _model.mensajeFocusNode ??= FocusNode();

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
      alignment: AlignmentDirectional(0.0, 0.0),
      child: StreamBuilder<ServiciosRecord>(
        stream: _model.chatServicio(
          uniqueQueryKey: valueOrDefault<String>(
            widget.servicio?.id,
            'id',
          ),
          requestFn: () => ServiciosRecord.getDocument(widget.servicio!),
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

          final containerServiciosRecord = snapshot.data!;

          return Container(
            width: 443.4,
            height: () {
              if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                return 1000.0;
              } else if (MediaQuery.sizeOf(context).width < kBreakpointMedium) {
                return 700.0;
              } else if (MediaQuery.sizeOf(context).width < kBreakpointLarge) {
                return 700.0;
              } else {
                return 800.0;
              }
            }(),
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).fondosPrincipales,
              boxShadow: [
                BoxShadow(
                  blurRadius: () {
                    if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                      return 0.0;
                    } else if (MediaQuery.sizeOf(context).width <
                        kBreakpointMedium) {
                      return 4.0;
                    } else if (MediaQuery.sizeOf(context).width <
                        kBreakpointLarge) {
                      return 4.0;
                    } else {
                      return 4.0;
                    }
                  }(),
                  color: Color(0x2E000000),
                  offset: Offset(
                    0.0,
                    () {
                      if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                        return 0.0;
                      } else if (MediaQuery.sizeOf(context).width <
                          kBreakpointMedium) {
                        return 2.0;
                      } else if (MediaQuery.sizeOf(context).width <
                          kBreakpointLarge) {
                        return 2.0;
                      } else {
                        return 2.0;
                      }
                    }(),
                  ),
                )
              ],
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(valueOrDefault<double>(
                  () {
                    if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                      return 0.0;
                    } else if (MediaQuery.sizeOf(context).width <
                        kBreakpointMedium) {
                      return 25.0;
                    } else if (MediaQuery.sizeOf(context).width <
                        kBreakpointLarge) {
                      return 25.0;
                    } else {
                      return 25.0;
                    }
                  }(),
                  0.0,
                )),
                topRight: Radius.circular(valueOrDefault<double>(
                  () {
                    if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                      return 0.0;
                    } else if (MediaQuery.sizeOf(context).width <
                        kBreakpointMedium) {
                      return 25.0;
                    } else if (MediaQuery.sizeOf(context).width <
                        kBreakpointLarge) {
                      return 25.0;
                    } else {
                      return 25.0;
                    }
                  }(),
                  0.0,
                )),
                bottomLeft: Radius.circular(valueOrDefault<double>(
                  () {
                    if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                      return 0.0;
                    } else if (MediaQuery.sizeOf(context).width <
                        kBreakpointMedium) {
                      return 25.0;
                    } else if (MediaQuery.sizeOf(context).width <
                        kBreakpointLarge) {
                      return 25.0;
                    } else {
                      return 25.0;
                    }
                  }(),
                  0.0,
                )),
                bottomRight: Radius.circular(valueOrDefault<double>(
                  () {
                    if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                      return 0.0;
                    } else if (MediaQuery.sizeOf(context).width <
                        kBreakpointMedium) {
                      return 25.0;
                    } else if (MediaQuery.sizeOf(context).width <
                        kBreakpointLarge) {
                      return 25.0;
                    } else {
                      return 25.0;
                    }
                  }(),
                  0.0,
                )),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(
                        valueOrDefault<double>(
                          () {
                            if (MediaQuery.sizeOf(context).width <
                                kBreakpointSmall) {
                              return 20.0;
                            } else if (MediaQuery.sizeOf(context).width <
                                kBreakpointMedium) {
                              return 30.0;
                            } else if (MediaQuery.sizeOf(context).width <
                                kBreakpointLarge) {
                              return 30.0;
                            } else {
                              return 30.0;
                            }
                          }(),
                          0.0,
                        ),
                        45.0,
                        valueOrDefault<double>(
                          () {
                            if (MediaQuery.sizeOf(context).width <
                                kBreakpointSmall) {
                              return 20.0;
                            } else if (MediaQuery.sizeOf(context).width <
                                kBreakpointMedium) {
                              return 30.0;
                            } else if (MediaQuery.sizeOf(context).width <
                                kBreakpointLarge) {
                              return 30.0;
                            } else {
                              return 30.0;
                            }
                          }(),
                          0.0,
                        ),
                        0.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 10.0, 0.0),
                              child: FlutterFlowIconButton(
                                borderRadius: 9000.0,
                                buttonSize: 40.0,
                                fillColor: FlutterFlowTheme.of(context)
                                    .colorBotonesSecundarios,
                                icon: Icon(
                                  Icons.chevron_left_sharp,
                                  color: FlutterFlowTheme.of(context)
                                      .textosSecundarios,
                                  size: 24.0,
                                ),
                                onPressed: () async {
                                  Navigator.pop(context);
                                },
                              ),
                            ),
                            if (valueOrDefault(currentUserDocument?.role, '') !=
                                'admin')
                              AuthUserStreamWidget(
                                builder: (context) => Container(
                                  width: 30.0,
                                  height: 30.0,
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                  child: CachedNetworkImage(
                                    fadeInDuration: Duration(milliseconds: 0),
                                    fadeOutDuration: Duration(milliseconds: 0),
                                    imageUrl: valueOrDefault<String>(
                                      containerServiciosRecord
                                                  .idconductor?.id ==
                                              currentUserReference?.id
                                          ? containerServiciosRecord
                                              .serviceInfo.fotoUsuario
                                          : containerServiciosRecord
                                              .dataConductor.perfil,
                                      'https://firebasestorage.googleapis.com/v0/b/apphive-inc.appspot.com/o/usersmedia%2F8hcdJty348FERcN69uWsgq?alt=media&token=8b12104e-9dc8-456b-a5c1-6bc8c5235250',
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            if (valueOrDefault(currentUserDocument?.role, '') !=
                                'admin')
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      7.0, 0.0, 5.0, 0.0),
                                  child: AuthUserStreamWidget(
                                    builder: (context) => Column(
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 5.0, 0.0),
                                          child: Text(
                                            containerServiciosRecord
                                                        .idconductor?.id ==
                                                    currentUserReference?.id
                                                ? containerServiciosRecord
                                                    .serviceInfo.nombreUsuario
                                                : '${containerServiciosRecord.dataConductor.nombre} ${containerServiciosRecord.dataConductor.apellido}',
                                            textAlign: TextAlign.start,
                                            style: FlutterFlowTheme.of(context)
                                                .headlineMedium
                                                .override(
                                                  font: GoogleFonts.interTight(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .headlineMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .headlineMedium
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .textoPlaca,
                                                  fontSize: 16.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .headlineMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .headlineMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 2.0, 5.0, 0.0),
                                          child: Text(
                                            containerServiciosRecord
                                                        .idconductor?.id ==
                                                    currentUserReference?.id
                                                ? (containerServiciosRecord
                                                            .serviceInfo
                                                            .tipoServicio ==
                                                        'express'
                                                    ? FFLocalizations.of(
                                                            context)
                                                        .getVariableText(
                                                        esText: 'pasajero',
                                                        enText: 'passenger',
                                                      )
                                                    : FFLocalizations.of(
                                                            context)
                                                        .getVariableText(
                                                        esText: 'Destinatario',
                                                        enText: 'Addressee',
                                                      ))
                                                : (containerServiciosRecord
                                                            .serviceInfo
                                                            .tipoServicio ==
                                                        'express'
                                                    ? FFLocalizations.of(
                                                            context)
                                                        .getVariableText(
                                                        esText: 'conductor',
                                                        enText: 'driver',
                                                      )
                                                    : FFLocalizations.of(
                                                            context)
                                                        .getVariableText(
                                                        esText: 'Mensajero',
                                                        enText: 'Messenger',
                                                      )),
                                            textAlign: TextAlign.start,
                                            style: FlutterFlowTheme.of(context)
                                                .headlineMedium
                                                .override(
                                                  font: GoogleFonts.interTight(
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .headlineMedium
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .textosSecundarios,
                                                  fontSize: 13.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.normal,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .headlineMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            if (valueOrDefault(currentUserDocument?.role, '') ==
                                'admin')
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 5.0, 0.0),
                                  child: AuthUserStreamWidget(
                                    builder: (context) => Text(
                                      FFLocalizations.of(context).getText(
                                        'jse72gz7' /* Chat del servicio */,
                                      ),
                                      textAlign: TextAlign.start,
                                      style: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .override(
                                            font: GoogleFonts.interTight(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineMedium
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .textoPlaca,
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .headlineMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .headlineMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        Expanded(
                          child: Builder(
                            builder: (context) {
                              final chat =
                                  containerServiciosRecord.chat.toList();
                              if (chat.isEmpty) {
                                return Container(
                                  width: double.infinity,
                                  height: double.infinity,
                                  child: MensajesPredeterminadosWidget(
                                    servicio: containerServiciosRecord,
                                  ),
                                );
                              }

                              return ListView.separated(
                                padding: EdgeInsets.fromLTRB(
                                  0,
                                  30.0,
                                  0,
                                  0,
                                ),
                                scrollDirection: Axis.vertical,
                                itemCount: chat.length,
                                separatorBuilder: (_, __) =>
                                    SizedBox(height: 20.0),
                                itemBuilder: (context, chatIndex) {
                                  final chatItem = chat[chatIndex];
                                  return Align(
                                    alignment: AlignmentDirectional(-1.0, 0.0),
                                    child: wrapWithModel(
                                      model: _model.chatBoxModels.getModel(
                                        chatIndex.toString(),
                                        chatIndex,
                                      ),
                                      updateCallback: () => safeSetState(() {}),
                                      child: ChatBoxWidget(
                                        key: Key(
                                          'Keyoig_${chatIndex.toString()}',
                                        ),
                                        id: chatItem.id,
                                        mensaje: chatItem.mensaje,
                                        time: chatItem.time!,
                                      ),
                                    ),
                                  );
                                },
                                controller: _model.listViewController,
                              );
                            },
                          ),
                        ),
                        if (valueOrDefault(currentUserDocument?.role, '') !=
                            'admin')
                          AuthUserStreamWidget(
                            builder: (context) => Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Divider(
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context)
                                      .colorBotonesSecundarios,
                                ),
                                Container(
                                  width: 100.0,
                                  height: 86.3,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .fondosPrincipales,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 20.0, 0.0),
                                          child: Container(
                                            width: 200.0,
                                            child: TextFormField(
                                              controller:
                                                  _model.mensajeTextController,
                                              focusNode:
                                                  _model.mensajeFocusNode,
                                              autofocus: false,
                                              obscureText: false,
                                              decoration: InputDecoration(
                                                isDense: true,
                                                labelStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textosSecundarios,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                hintText:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  'v7fob8s9' /* Escribe un mensaje */,
                                                ),
                                                hintStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textosSecundarios,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                enabledBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Color(0x00000000),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          14.0),
                                                ),
                                                focusedBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .bordeEnfocado,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          14.0),
                                                ),
                                                errorBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .error,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          14.0),
                                                ),
                                                focusedErrorBorder:
                                                    OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .error,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          14.0),
                                                ),
                                                filled: true,
                                                fillColor:
                                                    FlutterFlowTheme.of(context)
                                                        .fondosFields,
                                                contentPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(20.0, 25.0,
                                                            20.0, 25.0),
                                              ),
                                              style:
                                                  FlutterFlowTheme.of(context)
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
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .textosSecundarios,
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
                                              cursorColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              validator: _model
                                                  .mensajeTextControllerValidator
                                                  .asValidator(context),
                                            ),
                                          ),
                                        ),
                                      ),
                                      FlutterFlowIconButton(
                                        borderRadius: 900.0,
                                        buttonSize: 40.0,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .conectarydesconectar,
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .presionadoOpciones,
                                        hoverIconColor:
                                            FlutterFlowTheme.of(context).textos,
                                        icon: Icon(
                                          Icons.send_sharp,
                                          color: FlutterFlowTheme.of(context)
                                              .textos,
                                          size: 20.0,
                                        ),
                                        onPressed: () async {
                                          if (_model.mensajeTextController
                                                      .text !=
                                                  '') {
                                            await containerServiciosRecord
                                                .reference
                                                .update({
                                              ...mapToFirestore(
                                                {
                                                  'chat':
                                                      FieldValue.arrayUnion([
                                                    getChatFirestoreData(
                                                      createChatStruct(
                                                        id: currentUserUid,
                                                        mensaje: _model
                                                            .mensajeTextController
                                                            .text,
                                                        time:
                                                            getCurrentTimestamp,
                                                        tipo: containerServiciosRecord
                                                                    .idconductor
                                                                    ?.id ==
                                                                currentUserReference
                                                                    ?.id
                                                            ? 'conductor'
                                                            : 'usuario',
                                                        clearUnsetFields: false,
                                                      ),
                                                      true,
                                                    )
                                                  ]),
                                                },
                                              ),
                                            });
                                            await actions
                                                .sendOneSignalNotification(
                                              getRemoteConfigString(
                                                  'oneSignalAppId'),
                                              getRemoteConfigString(
                                                  'restApiKeyOneSignal'),
                                              getRemoteConfigString(
                                                  'IdChannelOneSignal'),
                                              containerServiciosRecord
                                                          .idconductor?.id ==
                                                      currentUserReference?.id
                                                  ? 'Nuevo mensaje del conductor'
                                                  : 'Nuevo mensaje del pasajero',
                                              _model.mensajeTextController.text,
                                              containerServiciosRecord
                                                          .idconductor?.id ==
                                                      currentUserReference?.id
                                                  ? containerServiciosRecord
                                                      .serviceInfo.idUsuario!.id
                                                  : containerServiciosRecord
                                                      .idconductor!.id,
                                              'usuario',
                                              'notificacionnormal.wav',
                                              'unSoloUsuario',
                                            );
                                            await _model.listViewController
                                                ?.animateTo(
                                              _model.listViewController!
                                                  .position.maxScrollExtent,
                                              duration:
                                                  Duration(milliseconds: 1),
                                              curve: Curves.ease,
                                            );
                                            safeSetState(() {
                                              _model.mensajeTextController
                                                  ?.clear();
                                            });
                                            return;
                                          } else {
                                            return;
                                          }
                                        },
                                      ),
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
              ].divide(SizedBox(width: 16.0)),
            ),
          );
        },
      ),
    );
  }
}
