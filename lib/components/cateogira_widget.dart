import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'cateogira_model.dart';
export 'cateogira_model.dart';

class CateogiraWidget extends StatefulWidget {
  const CateogiraWidget({
    super.key,
    required this.estado,
    required this.index,
    required this.document,
  });

  final bool? estado;
  final int? index;
  final DocumentReference? document;

  @override
  State<CateogiraWidget> createState() => _CateogiraWidgetState();
}

class _CateogiraWidgetState extends State<CateogiraWidget> {
  late CateogiraModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CateogiraModel());

    _model.switchValue = widget.estado!;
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
      child: Switch.adaptive(
        value: _model.switchValue!,
        onChanged: (newValue) async {
          safeSetState(() => _model.switchValue = newValue);
          if (newValue) {
            var _shouldSetState = false;
            _model.respuesta = await actions.updateCategoryStatusByIndex(
              widget.document!,
              widget.index!,
              true,
            );
            _shouldSetState = true;
            if (_model.respuesta!) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    FFLocalizations.of(context).getVariableText(
                      esText: 'Éxito al actualizar estado de la categoría',
                      enText: 'Category status update success',
                    ),
                    style: TextStyle(
                      color: FlutterFlowTheme.of(context).textos,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  duration: Duration(milliseconds: 2850),
                  backgroundColor: Color(0xFF01993D),
                ),
              );
              if (_shouldSetState) safeSetState(() {});
              return;
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    FFLocalizations.of(context).getVariableText(
                      esText: 'Error al cambiar estado de la categoría',
                      enText: 'Error changing category status',
                    ),
                    style: TextStyle(
                      color: FlutterFlowTheme.of(context).textos,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  duration: Duration(milliseconds: 2849),
                  backgroundColor: FlutterFlowTheme.of(context).error,
                ),
              );
              if (_shouldSetState) safeSetState(() {});
              return;
            }

            if (_shouldSetState) safeSetState(() {});
          } else {
            var _shouldSetState = false;
            _model.respuestaCopy = await actions.updateCategoryStatusByIndex(
              widget.document!,
              widget.index!,
              false,
            );
            _shouldSetState = true;
            if (_model.respuestaCopy!) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    FFLocalizations.of(context).getVariableText(
                      esText: 'Éxito al actualizar estado de la categoría',
                      enText: 'Category status update success',
                    ),
                    style: TextStyle(
                      color: FlutterFlowTheme.of(context).textos,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  duration: Duration(milliseconds: 2850),
                  backgroundColor: Color(0xFF01993D),
                ),
              );
              if (_shouldSetState) safeSetState(() {});
              return;
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    FFLocalizations.of(context).getVariableText(
                      esText: 'Error al cambiar estado de la categoría',
                      enText: 'Error changing category status',
                    ),
                    style: TextStyle(
                      color: FlutterFlowTheme.of(context).textos,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  duration: Duration(milliseconds: 2849),
                  backgroundColor: FlutterFlowTheme.of(context).error,
                ),
              );
              if (_shouldSetState) safeSetState(() {});
              return;
            }

            if (_shouldSetState) safeSetState(() {});
          }
        },
        activeColor: FlutterFlowTheme.of(context).textos,
        activeTrackColor: Color(0xFF07993F),
        inactiveTrackColor: FlutterFlowTheme.of(context).secondaryText,
        inactiveThumbColor: FlutterFlowTheme.of(context).fondosFields,
      ),
    );
  }
}
