import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'detalle_tomado_widget.dart' show DetalleTomadoWidget;
import 'package:flutter/material.dart';

class DetalleTomadoModel extends FlutterFlowModel<DetalleTomadoWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for nota widget.
  FocusNode? notaFocusNode;
  TextEditingController? notaTextController;
  String? Function(BuildContext, String?)? notaTextControllerValidator;

  /// Query cache managers for this widget.

  final _servicioManager = StreamRequestManager<ServiciosRecord>();
  Stream<ServiciosRecord> servicio({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<ServiciosRecord> Function() requestFn,
  }) =>
      _servicioManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearServicioCache() => _servicioManager.clear();
  void clearServicioCacheKey(String? uniqueKey) =>
      _servicioManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    notaFocusNode?.dispose();
    notaTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearServicioCache();
  }
}
