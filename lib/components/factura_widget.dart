import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'factura_model.dart';
export 'factura_model.dart';

class FacturaWidget extends StatefulWidget {
  const FacturaWidget({
    super.key,
    required this.servicio,
  });

  final ServiciosHistorialRecord? servicio;

  @override
  State<FacturaWidget> createState() => _FacturaWidgetState();
}

class _FacturaWidgetState extends State<FacturaWidget> {
  late FacturaModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FacturaModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).fondosPrincipales,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(10.0, 45.0, 10.0, 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  FlutterFlowIconButton(
                    borderRadius: 900.0,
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
                ],
              ),
            ),
            Container(
              width: MediaQuery.sizeOf(context).width * 1.0,
              height: MediaQuery.sizeOf(context).height * 1.0,
              decoration: BoxDecoration(
                color: Color(0xFFFBF9F9),
              ),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                child: custom_widgets.InvoiceReceiptWidget(
                  width: double.infinity,
                  height: double.infinity,
                  userId: currentUserUid,
                  idioma: FFLocalizations.of(context).languageCode,
                  currencySymbol: getRemoteConfigString('currency'),
                  logoUrl: FFAppConstants.logo,
                  servicio: widget.servicio!,
                  darkMode: Theme.of(context).brightness == Brightness.dark,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
