import '/administracion/navegacion/navegacion_widget.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'servicios_en_curso_widget.dart' show ServiciosEnCursoWidget;
import 'package:flutter/material.dart';

class ServiciosEnCursoModel extends FlutterFlowModel<ServiciosEnCursoWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for navegacion component.
  late NavegacionModel navegacionModel1;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<ServiciosRecord>();
  // Model for navegacion component.
  late NavegacionModel navegacionModel2;

  /// Query cache managers for this widget.

  final _serviciosEnCursoManager =
      StreamRequestManager<List<ServiciosRecord>>();
  Stream<List<ServiciosRecord>> serviciosEnCurso({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<ServiciosRecord>> Function() requestFn,
  }) =>
      _serviciosEnCursoManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearServiciosEnCursoCache() => _serviciosEnCursoManager.clear();
  void clearServiciosEnCursoCacheKey(String? uniqueKey) =>
      _serviciosEnCursoManager.clearRequest(uniqueKey);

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

    clearServiciosEnCursoCache();
  }
}
