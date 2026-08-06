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

import '/custom_code/actions/index.dart';
import '/flutter_flow/custom_functions.dart';
// End of automatic imports

import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Activa o desactiva el wakelock según [enable],
/// guarda la preferencia y actualiza FFAppState().apagadoPantalla.
Future<void> setScreenOnAction(bool enable) async {
  // 1) En móvil/tablet: aplicar wakelock y persistir elección
  if (!kIsWeb) {
    if (enable) {
      await WakelockPlus.enable();
    } else {
      await WakelockPlus.disable();
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('keepScreenAwake', enable);
  }

  // 2) Actualizar AppState
  FFAppState().apagadoPantalla = enable;
}
