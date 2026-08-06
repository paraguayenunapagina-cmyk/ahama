import '/chat/chat_box/chat_box_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'chaat_terminado_widget.dart' show ChaatTerminadoWidget;
import 'package:flutter/material.dart';

class ChaatTerminadoModel extends FlutterFlowModel<ChaatTerminadoWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for ListView widget.
  ScrollController? listViewController;
  // Models for chatBox dynamic component.
  late FlutterFlowDynamicModels<ChatBoxModel> chatBoxModels;

  @override
  void initState(BuildContext context) {
    listViewController = ScrollController();
    chatBoxModels = FlutterFlowDynamicModels(() => ChatBoxModel());
  }

  @override
  void dispose() {
    listViewController?.dispose();
    chatBoxModels.dispose();
  }
}
