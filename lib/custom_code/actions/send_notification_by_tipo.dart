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

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Envía notificaciones según [tipo] y registra el envío en Firestore:
/// - 'todos': a todos los dispositivos con tag 'rol' = 'usuario'.
/// - 'conductores': usuarios en Firestore con infoConductor.estado = 'activo'.
/// - 'pasajeros': usuarios en Firestore con estado = 'activo'.
/// Retorna `true` si todo fue exitoso, `false` en caso de error.
Future<bool> sendNotificationByTipo(
  String title,
  String message,
  String restApiKey,
  String androidChannelId,
  String oneSignalAppId,
  String tipo, // 'todos', 'conductores' o 'pasajeros'
) async {
  // 1. Prepara el payload base para OneSignal
  final body = <String, dynamic>{
    'app_id': oneSignalAppId,
    'headings': {'en': title},
    'contents': {'en': message},
    'android_channel_id': androidChannelId,
    'priority': 10,
  };

  // 2. Segmentación según tipo
  if (tipo == 'todos') {
    body['filters'] = [
      {
        'field': 'tag',
        'key': 'rol',
        'relation': '=',
        'value': 'usuario',
      }
    ];
  } else {
    final usersCol = FirebaseFirestore.instance.collection('users');
    QuerySnapshot snapshot;

    if (tipo == 'conductores') {
      snapshot = await usersCol
          .where('infoConductor.estado', isEqualTo: 'activo')
          .get();
    } else if (tipo == 'pasajeros') {
      snapshot = await usersCol.where('estado', isEqualTo: 'activo').get();
    } else {
      // Tipo desconocido: abortar
      return false;
    }

    final userIds = snapshot.docs.map((d) => d.id).toList();
    if (userIds.isEmpty) {
      return false;
    }

    // Construir filtros OR en OneSignal
    final filters = <Map<String, dynamic>>[];
    for (var i = 0; i < userIds.length; i++) {
      if (i > 0) filters.add({'operator': 'OR'});
      filters.add({
        'field': 'tag',
        'key': 'id',
        'relation': '=',
        'value': userIds[i],
      });
    }
    body['filters'] = filters;
  }

  // 3. Preparar batch para Firestore
  final batch = FirebaseFirestore.instance.batch();
  final notiRef = FirebaseFirestore.instance.collection('notificaciones').doc();

  try {
    // 4. Enviar la notificación a OneSignal
    final uri = Uri.parse('https://onesignal.com/api/v1/notifications');
    final headers = {
      'Content-Type': 'application/json; charset=utf-8',
      'Authorization': 'Basic $restApiKey',
    };
    final res = await http.post(uri, headers: headers, body: jsonEncode(body));

    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw Exception('OneSignal error ${res.statusCode}: ${res.body}');
    }

    // 5. Registrar estado en Firestore
    batch.set(notiRef, {
      'titulo': title,
      'mensaje': message,
      'destinatarios': tipo,
      'fecha': FieldValue.serverTimestamp(),
      'estado': 'exito',
    });
    await batch.commit();
    return true;
  } catch (e) {
    // 6. Registrar error en Firestore en otro batch
    final errorBatch = FirebaseFirestore.instance.batch();
    final errorRef =
        FirebaseFirestore.instance.collection('notificaciones').doc();
    errorBatch.set(errorRef, {
      'titulo': title,
      'mensaje': message,
      'destinatarios': tipo,
      'fecha': FieldValue.serverTimestamp(),
      'estado': 'error',
    });
    await errorBatch.commit();
    return false;
  }
}
