import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'webview_tilo_pay_model.dart';
export 'webview_tilo_pay_model.dart';

class WebviewTiloPayWidget extends StatefulWidget {
  const WebviewTiloPayWidget({
    super.key,
    required this.url,
    required this.monto,
  });

  final String? url;
  final double? monto;

  @override
  State<WebviewTiloPayWidget> createState() => _WebviewTiloPayWidgetState();
}

class _WebviewTiloPayWidgetState extends State<WebviewTiloPayWidget> {
  late WebviewTiloPayModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WebviewTiloPayModel());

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
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFFFCFEFF),
          borderRadius: BorderRadius.only(),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 40.0, 0.0, 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          FlutterFlowIconButton(
                            borderRadius: 900.0,
                            buttonSize: 40.0,
                            fillColor: Color(0xFFEAE9E9),
                            icon: Icon(
                              Icons.chevron_left_sharp,
                              color: Color(0xFF989898),
                              size: 24.0,
                            ),
                            onPressed: () async {
                              Navigator.pop(context);
                            },
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  10.0, 0.0, 35.0, 0.0),
                              child: Text(
                                FFLocalizations.of(context).getText(
                                  'lk2xdcla' /* Pagar recarga */,
                                ),
                                textAlign: TextAlign.start,
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(
                      height: 50.0,
                      thickness: 1.0,
                      indent: 15.0,
                      endIndent: 15.0,
                      color: Color(0xFFE6E6E6),
                    ),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(),
                        child: Container(
                          width: double.infinity,
                          height: double.infinity,
                          child: custom_widgets.TiloPayWebview(
                            width: double.infinity,
                            height: double.infinity,
                            url: widget.url!,
                            amount: widget.monto!,
                            userRef: currentUserReference!,
                            successRedirect:
                                'https://tilopaycongo.netlify.app/success',
                            onSuccess: () async {
                              context.goNamed(
                                RedirigirWidget.routeName,
                                extra: <String, dynamic>{
                                  '__transition_info__': TransitionInfo(
                                    hasTransition: true,
                                    transitionType: PageTransitionType.fade,
                                  ),
                                },
                              );
                            },
                          ),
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
