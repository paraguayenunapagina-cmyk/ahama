import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'componente_historial_pasajero_widget.dart'
    show ComponenteHistorialPasajeroWidget;
import 'package:flutter/material.dart';

class ComponenteHistorialPasajeroModel
    extends FlutterFlowModel<ComponenteHistorialPasajeroWidget> {
  /// Query cache managers for this widget.

  final _historialPasajeroManager =
      StreamRequestManager<List<ServiciosHistorialRecord>>();
  Stream<List<ServiciosHistorialRecord>> historialPasajero({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<ServiciosHistorialRecord>> Function() requestFn,
  }) =>
      _historialPasajeroManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearHistorialPasajeroCache() => _historialPasajeroManager.clear();
  void clearHistorialPasajeroCacheKey(String? uniqueKey) =>
      _historialPasajeroManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearHistorialPasajeroCache();
  }
}
