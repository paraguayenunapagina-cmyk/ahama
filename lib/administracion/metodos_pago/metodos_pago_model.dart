import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'metodos_pago_widget.dart' show MetodosPagoWidget;
import 'package:flutter/material.dart';

class MetodosPagoModel extends FlutterFlowModel<MetodosPagoWidget> {
  ///  Local state fields for this component.

  FFUploadedFile? fotoMetodo;

  ///  State fields for stateful widgets in this component.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  bool isDataUploading_uploadData291 = false;
  FFUploadedFile uploadedLocalFile_uploadData291 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for metodoNombre widget.
  FocusNode? metodoNombreFocusNode;
  TextEditingController? metodoNombreTextController;
  String? Function(BuildContext, String?)? metodoNombreTextControllerValidator;
  // Stores action output result for [Custom Action - createOrUpdateMetodosPago] action in Button widget.
  bool? crearCategoria;

  /// Query cache managers for this widget.

  final _metodosAdminManager = StreamRequestManager<List<MetodosPagoRecord>>();
  Stream<List<MetodosPagoRecord>> metodosAdmin({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<MetodosPagoRecord>> Function() requestFn,
  }) =>
      _metodosAdminManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearMetodosAdminCache() => _metodosAdminManager.clear();
  void clearMetodosAdminCacheKey(String? uniqueKey) =>
      _metodosAdminManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    metodoNombreFocusNode?.dispose();
    metodoNombreTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearMetodosAdminCache();
  }
}
