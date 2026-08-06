import '/flutter_flow/flutter_flow_util.dart';
import 'historial_detalle_widget.dart' show HistorialDetalleWidget;
import 'package:flutter/material.dart';

class HistorialDetalleModel extends FlutterFlowModel<HistorialDetalleWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for RatingBarRepartidor widget.
  double? ratingBarRepartidorValue1;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
