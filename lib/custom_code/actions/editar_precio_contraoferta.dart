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

/// Actualiza el campo `valor` de la contraoferta de un conductor dentro de un servicio,
/// usando un batch de Firestore. Retorna `true` si la operación fue exitosa,
/// `false` en caso de cualquier error o si no se encuentra la contraoferta.
Future<bool> editarPrecioContraoferta(
  DocumentReference servicioRef,
  DocumentReference userRef,
  double nuevoValor,
) async {
  try {
    // 1) Leer el documento de servicio
    final snap = await servicioRef.get();
    final data = snap.data() as Map<String, dynamic>? ?? {};

    // 2) Extraer la lista de contraofertas
    final rawList = data['contraofertas'] as List<dynamic>? ?? [];

    // 3) Convertir a List<Map<String, dynamic>>
    final ofertas =
        rawList.map((e) => Map<String, dynamic>.from(e as Map)).toList();

    // 4) Buscar la contraoferta del conductor
    final idx = ofertas.indexWhere((of) => of['id'] == userRef);
    if (idx < 0) {
      // No existe la contraoferta para este userRef
      return false;
    }

    // 5) Modificar solo el campo 'valor'
    ofertas[idx]['valor'] = nuevoValor;

    // 6) Preparar y ejecutar el batch
    final batch = FirebaseFirestore.instance.batch();
    batch.update(servicioRef, {'contraofertas': ofertas});
    await batch.commit();

    return true;
  } catch (e) {
    // En caso de error, devolver false
    return false;
  }
}
