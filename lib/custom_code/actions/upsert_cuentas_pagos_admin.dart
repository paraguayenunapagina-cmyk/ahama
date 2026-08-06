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

/// Inserta o actualiza una cuenta dentro de un documento de `cuentas_pagos_admin`.
/// - Si `cuentasDocRef` es null → crea un nuevo documento.
/// - Si el doc no existe → lo crea con un array que contiene la nueva cuenta.
/// - Si `index` es null → añade la cuenta al final del array.
/// - Si `index` no es null → reemplaza la posición indicada.
/// Devuelve `true` si todo salió bien, `false` en caso de error.
Future<bool> upsertCuentasPagosAdmin(
  DocumentReference? cuentasDocRef, // Opcional: si es null, se crea uno nuevo
  int? index, // Posición a actualizar (0-based), o null para añadir
  String idTitular, // 'id_titular'
  String nombreBanco, // 'nombre_banco'
  String numeroCuenta, // 'numero_cuenta'
  String tipoCuenta, // 'tipo_cuenta'
  String titularNombre, // 'titular'
) async {
  try {
    final firestore = FirebaseFirestore.instance;
    // Si no recibimos ref, generamos un doc nuevo
    final docRef =
        cuentasDocRef ?? firestore.collection('cuentas_pagos_admin').doc();

    // Datos de la cuenta
    final cuentaData = <String, dynamic>{
      'id_titular': idTitular,
      'nombre_banco': nombreBanco,
      'numero_cuenta': numeroCuenta,
      'tipo_cuenta': tipoCuenta,
      'titular': titularNombre,
    };

    final snap = await docRef.get();

    if (!snap.exists) {
      // Primera inserción: creamos el documento con el array inicial
      await docRef.set({
        'cuenta': [cuentaData]
      });
    } else if (index == null) {
      // Añadir al final del array
      await docRef.update({
        'cuenta': FieldValue.arrayUnion([cuentaData]),
      });
    } else {
      // Reemplazar en la posición indicada
      final listaRaw = snap.get('cuenta') as List<dynamic>;
      if (index < 0 || index >= listaRaw.length) {
        throw Exception('Índice fuera de rango: $index');
      }
      final lista = List<Map<String, dynamic>>.from(listaRaw);
      lista[index] = cuentaData;
      await docRef.update({'cuenta': lista});
    }

    return true;
  } catch (e) {
    // Opcional: loguear e
    print('upsertCuentasPagosAdmin error: $e');
    return false;
  }
}
