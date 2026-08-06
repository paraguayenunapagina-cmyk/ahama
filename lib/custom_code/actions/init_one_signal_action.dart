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

// IMPORT NECESARIO para detectar Web
import 'package:flutter/foundation.dart' show kIsWeb;

import 'package:onesignal_flutter/onesignal_flutter.dart';

/// Inicializa OneSignal en Android/iOS y asegura que los tags
/// 'id' y 'rol' siempre estén actualizados al usuario actual.
/// Si se ejecuta en Web, retorna false.
///
/// Parámetros (en FlutterFlow, en este orden):
/// 1. [oneSignalAppId] — OneSignal App ID (String)
/// 2. [userId]       — ID del usuario para el tag "id" (String)
Future<bool> initOneSignalAction(
  String oneSignalAppId,
  String userId,
) async {
  // 0. No hacemos nada en Web
  if (kIsWeb) {
    return false;
  }

  try {
    // 1. Inicializar OneSignal
    OneSignal.initialize(oneSignalAppId);

    // 2. Leer los tags actuales del dispositivo
    final existingTags = await OneSignal.User.getTags();

    // 3. Si no existe o cambió, actualizar el tag 'id'
    if (existingTags == null || existingTags['id'] != userId) {
      await OneSignal.User.addTags({'id': userId});
    }

    // 4. Asegurar que el tag 'rol' esté presente
    if (existingTags == null || existingTags['rol'] != 'usuario') {
      await OneSignal.User.addTags({'rol': 'usuario'});
    }

    return true;
  } catch (e) {
    print('Error en initOneSignalAction: $e');
    return false;
  }
}
