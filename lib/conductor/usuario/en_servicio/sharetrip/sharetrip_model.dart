import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'sharetrip_widget.dart' show SharetripWidget;
import 'package:flutter/material.dart';

class SharetripModel extends FlutterFlowModel<SharetripWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for nota widget.
  FocusNode? notaFocusNode;
  TextEditingController? notaTextController;
  String? Function(BuildContext, String?)? notaTextControllerValidator;

  /// Query cache managers for this widget.

  final _shareTripManager = StreamRequestManager<ServiciosRecord>();
  Stream<ServiciosRecord> shareTrip({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<ServiciosRecord> Function() requestFn,
  }) =>
      _shareTripManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearShareTripCache() => _shareTripManager.clear();
  void clearShareTripCacheKey(String? uniqueKey) =>
      _shareTripManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    notaFocusNode?.dispose();
    notaTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearShareTripCache();
  }
}
