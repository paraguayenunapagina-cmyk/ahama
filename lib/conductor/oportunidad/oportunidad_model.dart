import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'oportunidad_widget.dart' show OportunidadWidget;
import 'package:flutter/material.dart';

class OportunidadModel extends FlutterFlowModel<OportunidadWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for nota widget.
  FocusNode? notaFocusNode;
  TextEditingController? notaTextController;
  String? Function(BuildContext, String?)? notaTextControllerValidator;

  /// Query cache managers for this widget.

  final _servicioOportunidadManager = StreamRequestManager<ServiciosRecord>();
  Stream<ServiciosRecord> servicioOportunidad({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<ServiciosRecord> Function() requestFn,
  }) =>
      _servicioOportunidadManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearServicioOportunidadCache() => _servicioOportunidadManager.clear();
  void clearServicioOportunidadCacheKey(String? uniqueKey) =>
      _servicioOportunidadManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    notaFocusNode?.dispose();
    notaTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearServicioOportunidadCache();
  }
}
