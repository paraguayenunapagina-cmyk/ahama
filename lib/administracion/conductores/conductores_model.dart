import '/administracion/navegacion/navegacion_widget.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/request_manager.dart';

import 'conductores_widget.dart' show ConductoresWidget;
import 'package:flutter/material.dart';

class ConductoresModel extends FlutterFlowModel<ConductoresWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for navegacion component.
  late NavegacionModel navegacionModel1;
  // State field(s) for buscadorPC widget.
  FocusNode? buscadorPCFocusNode;
  TextEditingController? buscadorPCTextController;
  String? Function(BuildContext, String?)? buscadorPCTextControllerValidator;
  List<UsersRecord> simpleSearchResults1 = [];
  // State field(s) for ChoiceChipsPC widget.
  FormFieldController<List<String>>? choiceChipsPCValueController;
  String? get choiceChipsPCValue =>
      choiceChipsPCValueController?.value?.firstOrNull;
  set choiceChipsPCValue(String? val) =>
      choiceChipsPCValueController?.value = val != null ? [val] : [];
  // State field(s) for DropDownCEL widget.
  String? dropDownCELValue;
  FormFieldController<String>? dropDownCELValueController;
  // State field(s) for buscadorCEL widget.
  FocusNode? buscadorCELFocusNode;
  TextEditingController? buscadorCELTextController;
  String? Function(BuildContext, String?)? buscadorCELTextControllerValidator;
  List<UsersRecord> simpleSearchResults2 = [];
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<UsersRecord>();
  // Model for navegacion component.
  late NavegacionModel navegacionModel2;

  /// Query cache managers for this widget.

  final _conductorManager = StreamRequestManager<List<UsersRecord>>();
  Stream<List<UsersRecord>> conductor({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<UsersRecord>> Function() requestFn,
  }) =>
      _conductorManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearConductorCache() => _conductorManager.clear();
  void clearConductorCacheKey(String? uniqueKey) =>
      _conductorManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    navegacionModel1 = createModel(context, () => NavegacionModel());
    navegacionModel2 = createModel(context, () => NavegacionModel());
  }

  @override
  void dispose() {
    navegacionModel1.dispose();
    buscadorPCFocusNode?.dispose();
    buscadorPCTextController?.dispose();

    buscadorCELFocusNode?.dispose();
    buscadorCELTextController?.dispose();

    paginatedDataTableController.dispose();
    navegacionModel2.dispose();

    /// Dispose query cache managers for this widget.

    clearConductorCache();
  }
}
