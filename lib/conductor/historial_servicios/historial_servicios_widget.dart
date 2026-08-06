import '/auth/firebase_auth/auth_util.dart';
import '/conductor/componente_historial_conductor/componente_historial_conductor_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'historial_servicios_model.dart';
export 'historial_servicios_model.dart';

class HistorialServiciosWidget extends StatefulWidget {
  const HistorialServiciosWidget({super.key});

  static String routeName = 'historialServicios';
  static String routePath = '/historialServicios';

  @override
  State<HistorialServiciosWidget> createState() =>
      _HistorialServiciosWidgetState();
}

class _HistorialServiciosWidgetState extends State<HistorialServiciosWidget> {
  late HistorialServiciosModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HistorialServiciosModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
          child: wrapWithModel(
            model: _model.componenteHistorialConductorModel,
            updateCallback: () => safeSetState(() {}),
            child: ComponenteHistorialConductorWidget(
              tipo: 'conductor',
              usuario: currentUserReference!,
            ),
          ),
        ),
      ),
    );
  }
}
