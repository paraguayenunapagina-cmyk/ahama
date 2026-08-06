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

Future<String> actualizarContactoEmergencia(
  DocumentReference userRef,
  int index,
  String nombre,
  TelefonoStruct telefonoFF,
) async {
  try {
    // 1. Validación de referencia
    print('Validando referencia: ${userRef.path}');
    if (!userRef.path.startsWith('users/')) {
      return 'Error: La referencia debe ser de la colección users';
    }

    // 2. Obtener documento con timeout
    final userDoc = await userRef.get().timeout(const Duration(seconds: 5));
    if (!userDoc.exists) return 'Error: Documento no existe';

    // 3. Conversión EXPLÍCITA y SEGURA
    final Map<String, dynamic> userData =
        userDoc.data()! as Map<String, dynamic>;
    final List<dynamic> contactos =
        (userData['contactos'] as List<dynamic>?) ?? [];

    // Debug: Mostrar estructura completa
    print('=== ESTRUCTURA COMPLETA ===');
    print(contactos);

    // 4. Validación EXTRA de índice
    if (index < 0 || index >= contactos.length) {
      return 'Error: Índice $index inválido. Máximo: ${contactos.length - 1}';
    }

    // 5. Conversión GARANTIZADA del contacto
    final Map<String, dynamic> contactoViejo =
        Map<String, dynamic>.from(contactos[index] as Map);

    // 6. Crear nuevo contacto (estructura exacta)
    final Map<String, dynamic> nuevoContacto = {
      'fecha': contactoViejo['fecha'],
      'nombre': nombre,
      'telefono': {
        'bandera': telefonoFF.bandera,
        'lada': telefonoFF.lada,
        'país': telefonoFF.pais,
        'telefono_sin_lada': telefonoFF.telefonoSinLada,
      },
    };

    // 7. Reemplazo DIRECTO en una sola operación
    final List<dynamic> nuevosContactos = List.from(contactos)
      ..[index] = nuevoContacto;

    // 8. Transacción CONFIRMADA
    await FirebaseFirestore.instance.runTransaction((transaction) async {
      transaction.update(userRef, {'contactos': nuevosContactos});
    });

    return 'Actualización confirmada en Firestore';
  } on FirebaseException catch (e) {
    return 'Error de Firestore: ${e.message}';
  } catch (e, stack) {
    print('Error en runtime: $e\n$stack');
    return 'Error: Revise la consola para detalles';
  }
}
