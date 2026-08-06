import '/auth/firebase_auth/auth_util.dart';
import '/conductor/usuario/componente_historial_pasajero/componente_historial_pasajero_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'historial_pasajero_model.dart';
export 'historial_pasajero_model.dart';

class HistorialPasajeroWidget extends StatefulWidget {
  const HistorialPasajeroWidget({super.key});

  static String routeName = 'historialPasajero';
  static String routePath = '/historialPasajero';

  @override
  State<HistorialPasajeroWidget> createState() =>
      _HistorialPasajeroWidgetState();
}

class _HistorialPasajeroWidgetState extends State<HistorialPasajeroWidget> {
  late HistorialPasajeroModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HistorialPasajeroModel());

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
            model: _model.componenteHistorialPasajeroModel,
            updateCallback: () => safeSetState(() {}),
            child: ComponenteHistorialPasajeroWidget(
              tipo: 'pasajero',
              usuario: currentUserReference!,
            ),
          ),
        ),
      ),
    );
  }
}
