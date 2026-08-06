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

Future<void> sendOneSignalNotification(
  String oneSignalAppId,
  String restApiKey,
  String androidChannelId,
  String title,
  String message,
  String targetUserId,
  String targetRole,
  String soundName,
  String tipo, // 'admins', 'unSoloUsuario' u otro
) async {
  try {
    final uri = Uri.parse('https://onesignal.com/api/v1/notifications');
    final headers = {
      'Content-Type': 'application/json; charset=utf-8',
      'Authorization': 'Basic $restApiKey',
    };

    // Payload base sin iconUrl
    final body = <String, dynamic>{
      'app_id': oneSignalAppId,
      'headings': {'en': title},
      'contents': {'en': message},
      'android_channel_id': androidChannelId,
      'priority': 10, // garantiza heads-up en Android
    };

    // Sonido (iOS y Android)
    if (soundName.isNotEmpty) {
      body['ios_sound'] = soundName;
      body['android_sound'] = soundName;
    }

    // Segmentación
    if (tipo == 'admins') {
      // Sólo todos los admins (role == 'admin'), ignorando targetRole
      final snapshot = await FirebaseFirestore.instance
          .collection('users')
          .where('role', isEqualTo: 'admin')
          .get();

      final adminIds = snapshot.docs.map((d) => d.id).toList();
      print('Admins encontrados: $adminIds');

      if (adminIds.isEmpty) {
        print('No se encontraron administradores');
        return;
      }

      // Construir filtros OR entre cada ID
      final filtersList = <Map<String, dynamic>>[];
      for (var i = 0; i < adminIds.length; i++) {
        if (i > 0) {
          filtersList.add({'operator': 'OR'});
        }
        filtersList.add({
          'field': 'tag',
          'key': 'id',
          'relation': '=',
          'value': adminIds[i],
        });
      }
      body['filters'] = filtersList;
    } else if (tipo == 'unSoloUsuario' && targetUserId.isNotEmpty) {
      body['filters'] = [
        {'field': 'tag', 'key': 'id', 'relation': '=', 'value': targetUserId}
      ];
    } else if (targetRole.isNotEmpty) {
      body['filters'] = [
        {'field': 'tag', 'key': 'rol', 'relation': '=', 'value': targetRole}
      ];
    } else {
      body['included_segments'] = ['Subscribed Users'];
    }

    // Enviar la notificación
    final res = await http.post(uri, headers: headers, body: jsonEncode(body));
    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw Exception('OneSignal error ${res.statusCode}: ${res.body}');
    }

    print('Notificación enviada exitosamente');
  } catch (e) {
    print('Error al enviar notificación: $e');
  }
}
