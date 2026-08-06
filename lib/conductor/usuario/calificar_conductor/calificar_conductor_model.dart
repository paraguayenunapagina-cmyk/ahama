import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'calificar_conductor_widget.dart' show CalificarConductorWidget;
import 'package:flutter/material.dart';

class CalificarConductorModel
    extends FlutterFlowModel<CalificarConductorWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for RatingBarRepartidor widget.
  double? ratingBarRepartidorValue;
  // State field(s) for comentarioRepartidor widget.
  FocusNode? comentarioRepartidorFocusNode;
  TextEditingController? comentarioRepartidorTextController;
  String? Function(BuildContext, String?)?
      comentarioRepartidorTextControllerValidator;
  String? _comentarioRepartidorTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'xejmssfh' /* Debes agregar un comentario */,
      );
    }

    if (val.length < 4) {
      return FFLocalizations.of(context).getText(
        'ijx34qot' /* Mínimo 4 caracteres */,
      );
    }

    return null;
  }

  // Stores action output result for [Custom Action - procesarCalificacionTransporte] action in Button widget.
  bool? terminarServicioS;

  /// Query cache managers for this widget.

  final _servicioManager = StreamRequestManager<ServiciosHistorialRecord>();
  Stream<ServiciosHistorialRecord> servicio({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<ServiciosHistorialRecord> Function() requestFn,
  }) =>
      _servicioManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearServicioCache() => _servicioManager.clear();
  void clearServicioCacheKey(String? uniqueKey) =>
      _servicioManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    comentarioRepartidorTextControllerValidator =
        _comentarioRepartidorTextControllerValidator;
  }

  @override
  void dispose() {
    comentarioRepartidorFocusNode?.dispose();
    comentarioRepartidorTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearServicioCache();
  }
}
