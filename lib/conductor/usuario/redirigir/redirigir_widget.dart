import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/random_data_util.dart' as random_data;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'redirigir_model.dart';
export 'redirigir_model.dart';

class RedirigirWidget extends StatefulWidget {
  const RedirigirWidget({super.key});

  static String routeName = 'redirigir';
  static String routePath = '/redirigir';

  @override
  State<RedirigirWidget> createState() => _RedirigirWidgetState();
}

class _RedirigirWidgetState extends State<RedirigirWidget> {
  late RedirigirModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RedirigirModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(
        Duration(
          milliseconds: 1000,
        ),
      );
      if (valueOrDefault(currentUserDocument?.role, '') == 'usuario') {
        await actions.initOneSignalAction(
          getRemoteConfigString('oneSignalAppId'),
          currentUserUid,
        );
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
        FFAppState().sessionToken = random_data.randomString(
          15,
          20,
          true,
          true,
          true,
        );
        _model.estadoUsuario = await actions.detectarEstadoUsuario(
          currentUserReference!,
        );
        if (_model.estadoUsuario == 'conductorServicio') {
          _model.respuesta3 = await actions.startLocationUpdates(
            currentUserUid,
            currentUserDocument!.infoConductor.categoria,
            currentUserReference!,
            currentUserDisplayName,
            currentUserDocument!.infoConductor.vehiculo,
            currentUserDocument!.infoConductor.paqueteria,
            getRemoteConfigInt('distanceFilter'),
            getRemoteConfigInt('distanceFilter'),
          );

          context.goNamed(
            DetalleTomadoWidget.routeName,
            queryParameters: {
              'servicio': serializeParam(
                currentUserDocument?.infoConductor.idservicio,
                ParamType.DocumentReference,
              ),
            }.withoutNulls,
          );

          return;
        } else if (_model.estadoUsuario == 'conductorConectado') {
          _model.respuesta1 = await actions.startLocationUpdates(
            currentUserUid,
            currentUserDocument!.infoConductor.categoria,
            currentUserReference!,
            currentUserDisplayName,
            currentUserDocument!.infoConductor.vehiculo,
            currentUserDocument!.infoConductor.paqueteria,
            getRemoteConfigInt('distanceFilter'),
            getRemoteConfigInt('distanceFilter'),
          );

          context.goNamed(
            ConectadoWidget.routeName,
            extra: <String, dynamic>{
              '__transition_info__': TransitionInfo(
                hasTransition: true,
                transitionType: PageTransitionType.fade,
              ),
            },
          );

          return;
        } else if (_model.estadoUsuario == 'conductorInactivo') {
          context.goNamed(
            PaginaInicioWidget.routeName,
            queryParameters: {
              'tipo': serializeParam(
                'inicio',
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

          return;
        } else if (_model.estadoUsuario == 'usuarioEnServicio') {
          _model.infoServicio = await ServiciosRecord.getDocumentOnce(
              functions.convertirDocRefServicio(currentUserUid));
          await Future.delayed(
            Duration(
              milliseconds: 1000,
            ),
          );
          if (_model.infoServicio?.estado == 'Buscando conductor') {
            context.goNamed(
              EsperandoServicioWidget.routeName,
              queryParameters: {
                'servicio': serializeParam(
                  _model.infoServicio?.reference,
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

            return;
          } else {
            context.goNamed(
              DetalleServicioWidget.routeName,
              queryParameters: {
                'servicio': serializeParam(
                  _model.infoServicio?.reference,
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

            return;
          }
        } else if (_model.estadoUsuario == 'usuarioLibre') {
          context.goNamed(
            PaginaInicioWidget.routeName,
            queryParameters: {
              'tipo': serializeParam(
                'inicio',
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

          return;
        } else {
          return;
        }
      } else if (valueOrDefault(currentUserDocument?.role, '') == 'admin') {
        await actions.initOneSignalAction(
          getRemoteConfigString('oneSignalAppId'),
          currentUserUid,
        );

        context.goNamed(
          ServiciosEnCursoWidget.routeName,
          extra: <String, dynamic>{
            '__transition_info__': TransitionInfo(
              hasTransition: true,
              transitionType: PageTransitionType.fade,
            ),
          },
        );

        return;
      } else {
        return;
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).colorBotonesSecundarios,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [],
          ),
        ),
      ),
    );
  }
}
