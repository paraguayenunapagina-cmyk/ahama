import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'servicio_en_curso_widget.dart' show ServicioEnCursoWidget;
import 'package:flutter/material.dart';

class ServicioEnCursoModel extends FlutterFlowModel<ServicioEnCursoWidget> {
  /// Query cache managers for this widget.

  final _servicioRefManager = StreamRequestManager<ServiciosRecord>();
  Stream<ServiciosRecord> servicioRef({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<ServiciosRecord> Function() requestFn,
  }) =>
      _servicioRefManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearServicioRefCache() => _servicioRefManager.clear();
  void clearServicioRefCacheKey(String? uniqueKey) =>
      _servicioRefManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearServicioRefCache();
  }
}
