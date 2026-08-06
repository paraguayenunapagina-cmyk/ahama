import '/flutter_flow/flutter_flow_util.dart';
import 'solicitar_flete_widget.dart' show SolicitarFleteWidget;
import 'package:flutter/material.dart';

class SolicitarFleteModel extends FlutterFlowModel<SolicitarFleteWidget> {
  ///  Local state fields for this page.

  List<FFUploadedFile> imagenes = [];
  void addToImagenes(FFUploadedFile item) => imagenes.add(item);
  void removeFromImagenes(FFUploadedFile item) => imagenes.remove(item);
  void removeAtIndexFromImagenes(int index) => imagenes.removeAt(index);
  void insertAtIndexInImagenes(int index, FFUploadedFile item) =>
      imagenes.insert(index, item);
  void updateImagenesAtIndex(int index, Function(FFUploadedFile) updateFn) =>
      imagenes[index] = updateFn(imagenes[index]);

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataSxh = false;
  FFUploadedFile uploadedLocalFile_uploadDataSxh =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Custom Action - checkZoneForAddress] action in Button widget.
  String? resultadoZona2;
  // Stores action output result for [Custom Action - calcularTarifaEnRuta] action in Button widget.
  double? tarifaCalculada;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
