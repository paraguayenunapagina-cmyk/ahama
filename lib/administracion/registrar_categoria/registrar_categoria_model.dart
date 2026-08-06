import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/components/cateogira_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'registrar_categoria_widget.dart' show RegistrarCategoriaWidget;
import 'package:flutter/material.dart';

class RegistrarCategoriaModel
    extends FlutterFlowModel<RegistrarCategoriaWidget> {
  ///  Local state fields for this component.

  CategoriasStruct? data;
  void updateDataStruct(Function(CategoriasStruct) updateFn) {
    updateFn(data ??= CategoriasStruct());
  }

  FFUploadedFile? imagen;

  ///  State fields for stateful widgets in this component.

  // Model for cateogira component.
  late CateogiraModel cateogiraModel;

  @override
  void initState(BuildContext context) {
    cateogiraModel = createModel(context, () => CateogiraModel());
  }

  @override
  void dispose() {
    cateogiraModel.dispose();
  }
}
