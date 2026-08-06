// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// End of automatic imports

import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Lee la preferencia guardada, aplica o desactiva el wakelock
/// y guarda el resultado en AppState.apagadoPantalla.
Future<void> getScreenStatusAction() async {
  bool enable;

  // 1) En web siempre false
  if (kIsWeb) {
    enable = false;
  } else {
    // 2) Leer la preferencia (o false si no existe)
    final prefs = await SharedPreferences.getInstance();
    enable = prefs.getBool('keepScreenAwake') ?? false;
  }

  // 3) Aplicar wakelock (solo en móvil)
  if (!kIsWeb) {
    if (enable) {
      await WakelockPlus.enable();
    } else {
      await WakelockPlus.disable();
    }
  }

  // 4) Guardar en AppState
  FFAppState().apagadoPantalla = enable;
}
