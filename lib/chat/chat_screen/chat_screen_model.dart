import '/backend/backend.dart';
import '/chat/chat_box/chat_box_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'chat_screen_widget.dart' show ChatScreenWidget;
import 'package:flutter/material.dart';

class ChatScreenModel extends FlutterFlowModel<ChatScreenWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for ListView widget.
  ScrollController? listViewController;
  // Models for chatBox dynamic component.
  late FlutterFlowDynamicModels<ChatBoxModel> chatBoxModels;
  // State field(s) for mensaje widget.
  FocusNode? mensajeFocusNode;
  TextEditingController? mensajeTextController;
  String? Function(BuildContext, String?)? mensajeTextControllerValidator;

  /// Query cache managers for this widget.

  final _chatServicioManager = StreamRequestManager<ServiciosRecord>();
  Stream<ServiciosRecord> chatServicio({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<ServiciosRecord> Function() requestFn,
  }) =>
      _chatServicioManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearChatServicioCache() => _chatServicioManager.clear();
  void clearChatServicioCacheKey(String? uniqueKey) =>
      _chatServicioManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    listViewController = ScrollController();
    chatBoxModels = FlutterFlowDynamicModels(() => ChatBoxModel());
  }

  @override
  void dispose() {
    listViewController?.dispose();
    chatBoxModels.dispose();
    mensajeFocusNode?.dispose();
    mensajeTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearChatServicioCache();
  }
}
