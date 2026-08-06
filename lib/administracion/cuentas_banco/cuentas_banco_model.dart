import '/administracion/navegacion/navegacion_widget.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'cuentas_banco_widget.dart' show CuentasBancoWidget;
import 'package:flutter/material.dart';

class CuentasBancoModel extends FlutterFlowModel<CuentasBancoWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for navegacion component.
  late NavegacionModel navegacionModel1;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<CuentaStruct>();
  // Model for navegacion component.
  late NavegacionModel navegacionModel2;

  /// Query cache managers for this widget.

  final _cuentasRegistradasManager =
      StreamRequestManager<List<CuentasPagosAdminRecord>>();
  Stream<List<CuentasPagosAdminRecord>> cuentasRegistradas({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<CuentasPagosAdminRecord>> Function() requestFn,
  }) =>
      _cuentasRegistradasManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCuentasRegistradasCache() => _cuentasRegistradasManager.clear();
  void clearCuentasRegistradasCacheKey(String? uniqueKey) =>
      _cuentasRegistradasManager.clearRequest(uniqueKey);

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

    clearCuentasRegistradasCache();
  }
}
