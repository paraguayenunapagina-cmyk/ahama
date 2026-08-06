import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'metodo_pago_widget.dart' show MetodoPagoWidget;
import 'package:flutter/material.dart';

class MetodoPagoModel extends FlutterFlowModel<MetodoPagoWidget> {
  /// Query cache managers for this widget.

  final _metodosPagoManager = StreamRequestManager<List<MetodosPagoRecord>>();
  Stream<List<MetodosPagoRecord>> metodosPago({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<MetodosPagoRecord>> Function() requestFn,
  }) =>
      _metodosPagoManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearMetodosPagoCache() => _metodosPagoManager.clear();
  void clearMetodosPagoCacheKey(String? uniqueKey) =>
      _metodosPagoManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearMetodosPagoCache();
  }
}
