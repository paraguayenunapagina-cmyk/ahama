import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'calificaciones_widget.dart' show CalificacionesWidget;
import 'package:flutter/material.dart';

class CalificacionesModel extends FlutterFlowModel<CalificacionesWidget> {
  /// Query cache managers for this widget.

  final _dataUsuarioManager = StreamRequestManager<UsersRecord>();
  Stream<UsersRecord> dataUsuario({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<UsersRecord> Function() requestFn,
  }) =>
      _dataUsuarioManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDataUsuarioCache() => _dataUsuarioManager.clear();
  void clearDataUsuarioCacheKey(String? uniqueKey) =>
      _dataUsuarioManager.clearRequest(uniqueKey);

  final _calificacionesManager =
      StreamRequestManager<List<CalificacionesRecord>>();
  Stream<List<CalificacionesRecord>> calificaciones({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<CalificacionesRecord>> Function() requestFn,
  }) =>
      _calificacionesManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCalificacionesCache() => _calificacionesManager.clear();
  void clearCalificacionesCacheKey(String? uniqueKey) =>
      _calificacionesManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearDataUsuarioCache();

    clearCalificacionesCache();
  }
}
