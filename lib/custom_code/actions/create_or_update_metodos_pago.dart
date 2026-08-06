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

import '/flutter_flow/uploaded_file.dart'; // ← FFUploadedFile

import 'dart:async';
import 'dart:typed_data'; // ← Para Uint8List
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

/// Crea o actualiza la colección "metodos_pago":
/// 1) Valida que el archivo sea JPG/JPEG/PNG/GIF.
/// 2) Sube la imagen a Storage en "/users/{idUsuario}/uploads/".
/// 3) Guarda la URL en el campo `src` dentro de `data`.
/// Retorna `true` si todo sale bien, o `false` en caso de error.
///
/// Parámetros (deben coincidir EXACTAMENTE con la UI):
///  • `nombre`       (String)
///  • `uploadedFile` (FFUploadedFile)
///  • `idUsuario`    (String)
Future<bool> createOrUpdateMetodosPago(
  String nombre,
  FFUploadedFile uploadedFile,
  String idUsuario,
) async {
  // --- Validaciones de null-safety ---
  // Nombre del archivo
  final name = uploadedFile.name ?? '';
  if (name.isEmpty) {
    return false;
  }
  // Bytes del archivo
  final Uint8List? bytes = uploadedFile.bytes;
  if (bytes == null) {
    return false;
  }

  // 1) Validar extensión
  final ext = name.contains('.') ? name.split('.').last.toLowerCase() : '';
  const allowed = ['jpg', 'jpeg', 'png', 'gif'];
  if (!allowed.contains(ext)) {
    return false;
  }

  try {
    // 2) Subir a Firebase Storage
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final path = 'users/$idUsuario/uploads/${timestamp}_$name';
    final storageRef = FirebaseStorage.instance.ref().child(path);
    await storageRef.putData(bytes);
    final downloadUrl = await storageRef.getDownloadURL();

    // 3) Crear o actualizar documento en Firestore
    final col = FirebaseFirestore.instance.collection('metodos_pago');
    final snapshot = await col.limit(1).get();

    final entry = {
      'nombre': nombre,
      'src': downloadUrl,
    };

    if (snapshot.docs.isEmpty) {
      await col.add({
        'data': [entry]
      });
    } else {
      final docId = snapshot.docs.first.id;
      await col.doc(docId).update({
        'data': FieldValue.arrayUnion([entry]),
      });
    }

    return true;
  } catch (e) {
    return false;
  }
}
