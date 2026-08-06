import '/administracion/navegacion/navegacion_widget.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'buzon_sugerencias_widget.dart' show BuzonSugerenciasWidget;
import 'package:flutter/material.dart';

class BuzonSugerenciasModel extends FlutterFlowModel<BuzonSugerenciasWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for navegacion component.
  late NavegacionModel navegacionModel1;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<BuzonRecord>();
  // Model for navegacion component.
  late NavegacionModel navegacionModel2;

  /// Query cache managers for this widget.

  final _buzonManager = StreamRequestManager<List<BuzonRecord>>();
  Stream<List<BuzonRecord>> buzon({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<BuzonRecord>> Function() requestFn,
  }) =>
      _buzonManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearBuzonCache() => _buzonManager.clear();
  void clearBuzonCacheKey(String? uniqueKey) =>
      _buzonManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    navegacionModel1 = createModel(context, () => NavegacionModel());
    navegacionModel2 = createModel(context, () => NavegacionModel());
  }

  @override
  void dispose() {
    navegacionModel1.dispose();
    paginatedDataTableController.dispose();
    navegacionModel2.dispose();

    /// Dispose query cache managers for this widget.

    clearBuzonCache();
  }
}
