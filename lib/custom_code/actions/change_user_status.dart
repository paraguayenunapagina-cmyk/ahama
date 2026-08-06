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

/// Cambia el estado de un usuario o conductor usando batch writes.
/// - [userRef]: referencia al documento en “users”
/// - [tipo]: "conductor" o "pasajero"
/// - [estadoActual]: para conductor: "activo", "pendiente" o "suspendido";
///                   para pasajero: "activo" o "suspendido"
///
/// Retorna `true` si el batch commit fue exitoso, `false` en caso de error.
Future<bool> changeUserStatus(
  DocumentReference userRef,
  String tipo,
  String estadoActual,
) async {
  final db = FirebaseFirestore.instance;
  final batch = db.batch();

  try {
    if (tipo == 'conductor') {
      if (estadoActual == 'activo') {
        // De activo → suspendido
        batch.update(userRef, {
          'infoConductor.estado': 'suspendido',
          'infoConductor.conectado': false,
        });
        batch.delete(
          db.collection('driverLocations').doc(userRef.id),
        );
        // Si manejas rastreo en segundo plano, invoca aquí tu método stopTracking()
      } else {
        // De suspendido/pendiente → activo
        batch.update(userRef, {
          'infoConductor.estado': 'activo',
        });
      }
    } else if (tipo == 'pasajero') {
      // Alterna estado activo ↔ suspendido
      batch.update(userRef, {
        'estado': estadoActual == 'activo' ? 'suspendido' : 'activo',
      });
    } else {
      throw Exception('Parámetro "tipo" inválido: $tipo');
    }

    await batch.commit();
    return true;
  } catch (e) {
    print('Error en changeUserStatus: $e');
    return false;
  }
}
