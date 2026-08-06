import '/administracion/navegacion/navegacion_widget.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'listazonas_widget.dart' show ListazonasWidget;
import 'package:flutter/material.dart';

class ListazonasModel extends FlutterFlowModel<ListazonasWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for navegacion component.
  late NavegacionModel navegacionModel1;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<ZonasRecord>();
  // Model for navegacion component.
  late NavegacionModel navegacionModel2;

  /// Query cache managers for this widget.

  final _poligonosManager = StreamRequestManager<List<ZonasRecord>>();
  Stream<List<ZonasRecord>> poligonos({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<ZonasRecord>> Function() requestFn,
  }) =>
      _poligonosManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearPoligonosCache() => _poligonosManager.clear();
  void clearPoligonosCacheKey(String? uniqueKey) =>
      _poligonosManager.clearRequest(uniqueKey);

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

    clearPoligonosCache();
  }
}
