import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'package:flutter/material.dart';
import 'movimientos_model.dart';
export 'movimientos_model.dart';

class MovimientosWidget extends StatefulWidget {
  const MovimientosWidget({super.key});

  static String routeName = 'movimientos';
  static String routePath = '/movimientos';

  @override
  State<MovimientosWidget> createState() => _MovimientosWidgetState();
}

class _MovimientosWidgetState extends State<MovimientosWidget> {
  late MovimientosModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MovimientosModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ServiciosHistorialRecord>>(
      stream: FFAppState().serviciosHistorial(
        uniqueQueryKey: currentUserUid,
        requestFn: () => queryServiciosHistorialRecord(
          queryBuilder: (serviciosHistorialRecord) =>
              serviciosHistorialRecord.where(
            'idconductor',
            isEqualTo: currentUserReference,
          ),
        ),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).fondosPrincipales,
            body: Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            ),
          );
        }
        List<ServiciosHistorialRecord> movimientosServiciosHistorialRecordList =
            snapshot.data!;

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
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Container(
                    width: MediaQuery.sizeOf(context).width * 1.0,
                    height: MediaQuery.sizeOf(context).height * 1.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                    ),
                    child: Container(
                      width: double.infinity,
                      height: double.infinity,
                      child: custom_widgets.EarningsSummaryWidget(
                        width: double.infinity,
                        height: double.infinity,
                        viajes: movimientosServiciosHistorialRecordList,
                        languageCode: FFLocalizations.of(context).languageCode,
                        currencySymbol: getRemoteConfigString('currency'),
                        darkMode:
                            Theme.of(context).brightness == Brightness.dark,
                        onHistoryTap: () async {
                          context.pushNamed(
                            HistorialServiciosWidget.routeName,
                            extra: <String, dynamic>{
                              '__transition_info__': TransitionInfo(
                                hasTransition: true,
                                transitionType: PageTransitionType.fade,
                              ),
                            },
                          );
                        },
                        onBackTap: () async {
                          context.safePop();
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
