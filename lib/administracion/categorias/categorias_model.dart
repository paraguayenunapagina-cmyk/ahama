import '/administracion/navegacion/navegacion_widget.dart';
import '/backend/backend.dart';
import '/components/cateogira_widget.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'categorias_widget.dart' show CategoriasWidget;
import 'package:flutter/material.dart';

class CategoriasModel extends FlutterFlowModel<CategoriasWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for navegacion component.
  late NavegacionModel navegacionModel1;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<CategoriasStruct>();
  // Models for cateogira dynamic component.
  late FlutterFlowDynamicModels<CateogiraModel> cateogiraModels;
  // Model for navegacion component.
  late NavegacionModel navegacionModel2;

  /// Query cache managers for this widget.

  final _categoriasAdminManager =
      StreamRequestManager<List<CategoriasRecord>>();
  Stream<List<CategoriasRecord>> categoriasAdmin({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<CategoriasRecord>> Function() requestFn,
  }) =>
      _categoriasAdminManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCategoriasAdminCache() => _categoriasAdminManager.clear();
  void clearCategoriasAdminCacheKey(String? uniqueKey) =>
      _categoriasAdminManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    navegacionModel1 = createModel(context, () => NavegacionModel());
    cateogiraModels = FlutterFlowDynamicModels(() => CateogiraModel());
    navegacionModel2 = createModel(context, () => NavegacionModel());
  }

  @override
  void dispose() {
    navegacionModel1.dispose();
    paginatedDataTableController.dispose();
    cateogiraModels.dispose();
    navegacionModel2.dispose();

    /// Dispose query cache managers for this widget.

    clearCategoriasAdminCache();
  }
}
