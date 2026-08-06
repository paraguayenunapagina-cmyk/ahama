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

import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:device_info_plus/device_info_plus.dart';

/// Devuelve un identificador de dispositivo: - Android: androidInfo.id - iOS:
/// identifierForVendor - Web u otras plataformas: "error"
Future<String> getDeviceId() async {
  // 1) Web → no soportado
  if (kIsWeb) {
    return 'error';
  }

  final deviceInfo = DeviceInfoPlugin();
  try {
    // 2) Android
    if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      return androidInfo.id ?? '';
    }
    // 3) iOS
    else if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      return iosInfo.identifierForVendor ?? '';
    }
  } catch (e) {
    // En caso de fallo devolvemos cadena vacía
    print('Error obteniendo Device ID: $e');
    return '';
  }

  // 4) Desktop u otras plataformas → no soportado
  return 'error';
}
