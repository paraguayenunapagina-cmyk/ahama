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

/// Elimina la solicitud de recarga y marca el movimiento correspondiente.
/// Además, si `tipo == true`, suma el valor al campo `balance` del usuario.
Future<bool> processSolicitudRecarga(
  DocumentReference referencia,
  bool tipo,
) async {
  final db = FirebaseFirestore.instance;
  final batch = db.batch();

  try {
    // 1) Leer datos de la solicitud
    final snap = await referencia.get();
    final data = snap.data() as Map<String, dynamic>;
    final double valor = (data['valor'] as num?)?.toDouble() ?? 0.0;
    // 'idusuario' es un DocumentReference a la colección 'users'
    final DocumentReference userRef = data['idusuario'] as DocumentReference;

    // 2) Si la recarga fue aprobada, sumar al balance del usuario
    if (tipo && valor > 0) {
      batch.update(userRef, {
        'balance': FieldValue.increment(valor),
      });
    }

    // 3) Marcar el movimiento en 'movimientos'
    final movRef = db.collection('movimientos').doc(referencia.id);
    batch.update(movRef, {
      'tipo': tipo ? 'Recarga' : 'RecargaRechazada',
      'fecha': FieldValue.serverTimestamp(),
    });

    // 4) Borrar la solicitud
    batch.delete(referencia);

    // 5) Commit atómico de todas las operaciones
    await batch.commit();
    return true;
  } catch (e) {
    print('❌ processSolicitudRecarga error: $e');
    return false;
  }
}
