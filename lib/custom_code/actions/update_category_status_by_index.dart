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

import 'package:cloud_firestore/cloud_firestore.dart';

Future<bool> updateCategoryStatusByIndex(
  DocumentReference documentReference,
  int categoryIndex,
  bool newEstado,
) async {
  try {
    // 1. Obtener el documento
    DocumentSnapshot docSnapshot = await documentReference.get();
    if (!docSnapshot.exists) {
      print("❌ Error: Documento no existe en Firestore.");
      return false;
    }

    // 2. Extraer el array 'registradas' (ajustado a tu estructura)
    List<dynamic> registradas = docSnapshot['registradas'] ?? [];

    // 3. Validar el índice
    if (categoryIndex < 0 || categoryIndex >= registradas.length) {
      print("❌ Error: Índice de categoría inválido.");
      return false;
    }

    // 4. Actualizar SOLO el campo 'estado' en el map específico
    registradas[categoryIndex]['estado'] = newEstado;

    // 5. Guardar cambios en Firestore
    await documentReference.update({'registradas': registradas});
    print("✅ Campo 'estado' actualizado correctamente.");
    return true;
  } catch (e) {
    print("❌ Error crítico: $e");
    return false;
  }
}
