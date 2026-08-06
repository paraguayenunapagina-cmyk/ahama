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

Future<String> detectarEstadoUsuario(
  DocumentReference userRef,
) async {
  final fs = FirebaseFirestore.instance;
  final snap = await userRef.get();
  final data = snap.data() as Map<String, dynamic>? ?? {};

  // 1) ¿Es conductor?
  final info = data['infoConductor'] as Map<String, dynamic>?;
  if (info != null) {
    final conectado = info['conectado'] as bool? ?? false;

    if (conectado) {
      // 1.a) Conductor conectado → ¿tiene servicio como conductor?
      final svcC = await fs
          .collection('servicios')
          .where('idconductor', isEqualTo: userRef)
          .limit(1)
          .get();
      return svcC.docs.isNotEmpty ? 'conductorServicio' : 'conductorConectado';
    }

    // 1.b) Conductor desconectado → reviso servicio como pasajero
    //     usando .doc(userRef.id).get() tal como en tu código original
    final pending = await fs.collection('servicios').doc(userRef.id).get();
    return pending.exists ? 'usuarioEnServicio' : 'usuarioLibre';
  }

  // 2) No es conductor → idem: reviso servicio como pasajero
  final pending = await fs.collection('servicios').doc(userRef.id).get();
  return pending.exists ? 'usuarioEnServicio' : 'usuarioLibre';
}
