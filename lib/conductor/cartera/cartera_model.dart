import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'cartera_widget.dart' show CarteraWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CarteraModel extends FlutterFlowModel<CarteraWidget> {
  ///  Local state fields for this page.

  double? valor = 0.0;

  int? cuentaSeleccionada;

  CuentaStruct? cuenta;
  void updateCuentaStruct(Function(CuentaStruct) updateFn) {
    updateFn(cuenta ??= CuentaStruct());
  }

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for Switch widget.
  bool? switchValue;
  // State field(s) for precio widget.
  FocusNode? precioFocusNode;
  TextEditingController? precioTextController;
  late MaskTextInputFormatter precioMask;
  String? Function(BuildContext, String?)? precioTextControllerValidator;
  String? _precioTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        '2citu1sy' /* Ingresa el valor a recargar */,
      );
    }

    if (val.length < 2) {
      return FFLocalizations.of(context).getText(
        'szzepd05' /* Mínimo 2 números */,
      );
    }

    return null;
  }

  // Stores action output result for [Custom Action - getTiloPayUrl] action in Button widget.
  String? url1;
  // Stores action output result for [Custom Action - getTiloPayUrl] action in Button widget.
  String? url2;

  /// Query cache managers for this widget.

  final _cuentasTransferenciaAdminManager =
      StreamRequestManager<List<CuentasPagosAdminRecord>>();
  Stream<List<CuentasPagosAdminRecord>> cuentasTransferenciaAdmin({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<CuentasPagosAdminRecord>> Function() requestFn,
  }) =>
      _cuentasTransferenciaAdminManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCuentasTransferenciaAdminCache() =>
      _cuentasTransferenciaAdminManager.clear();
  void clearCuentasTransferenciaAdminCacheKey(String? uniqueKey) =>
      _cuentasTransferenciaAdminManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    precioTextControllerValidator = _precioTextControllerValidator;
  }

  @override
  void dispose() {
    precioFocusNode?.dispose();
    precioTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearCuentasTransferenciaAdminCache();
  }
}
