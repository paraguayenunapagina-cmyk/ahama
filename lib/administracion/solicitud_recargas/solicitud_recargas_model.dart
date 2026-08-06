import '/administracion/navegacion/navegacion_widget.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'solicitud_recargas_widget.dart' show SolicitudRecargasWidget;
import 'package:flutter/material.dart';

class SolicitudRecargasModel extends FlutterFlowModel<SolicitudRecargasWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for navegacion component.
  late NavegacionModel navegacionModel1;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<SolicitudRecargasRecord>();
  // Model for navegacion component.
  late NavegacionModel navegacionModel2;

  /// Query cache managers for this widget.

  final _solicitudRecargasManager =
      StreamRequestManager<List<SolicitudRecargasRecord>>();
  Stream<List<SolicitudRecargasRecord>> solicitudRecargas({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<SolicitudRecargasRecord>> Function() requestFn,
  }) =>
      _solicitudRecargasManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearSolicitudRecargasCache() => _solicitudRecargasManager.clear();
  void clearSolicitudRecargasCacheKey(String? uniqueKey) =>
      _solicitudRecargasManager.clearRequest(uniqueKey);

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

    clearSolicitudRecargasCache();
  }
}
