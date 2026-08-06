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

import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:geoflutterfire2/geoflutterfire2.dart';
import 'package:image/image.dart' as img;
import '/flutter_flow/upload_data.dart'; // Para FFUploadedFile
import 'package:http/http.dart' as http;
import 'dart:convert';

Future<String> solicitarServicio(
  DireccionesStruct serviceInfo,
  double precioBase,
  TimesStruct times,
  String categoriaBuscada,
  int radioKm,
  String servicioId,
  String tipo, // 'express' o 'paqueteria'
  List<FFUploadedFile>? imagenes,
  // Parámetros para notificaciones multilenguaje
  String oneSignalAppId,
  String oneSignalRestKey,
  String androidChannelId,
  String notifTitleEs,
  String notifTitleEn,
  String notifMsgEs,
  String notifMsgEn,
  String largeIconUrl,
) async {
  final firestore = FirebaseFirestore.instance;
  final geo = GeoFlutterFire();
  final auth = FirebaseAuth.instance;
  final user = auth.currentUser;
  if (user == null) {
    return 'Usuario no autenticado';
  }
  final userId = user.uid;

  // 1) Validar coordenadas
  if (serviceInfo.coordenadasOrigen == null) {
    return 'Coordenadas origen inválidas';
  }
  final lat = serviceInfo.coordenadasOrigen!.latitude;
  final lng = serviceInfo.coordenadasOrigen!.longitude;
  final center = geo.point(latitude: lat, longitude: lng);

  // 2) Buscar conductores cercanos
  final radius = radioKm.toDouble();
  final ref = firestore.collection('driverLocations');
  final nearbyDocs = await geo
      .collection(collectionRef: ref)
      .within(
          center: center, radius: radius, field: 'position', strictMode: true)
      .first;

  // 3) Filtrar según tipo
  final filteredDrivers = (tipo == 'paqueteria')
      ? nearbyDocs.where((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return data['paqueteria'] == true;
        }).toList()
      : nearbyDocs.where((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return data['categoria'] == categoriaBuscada;
        }).toList();

  if (filteredDrivers.isEmpty) {
    return 'No hay conductores cercanos';
  }

  // 4) Preparar serviceInfoMap
  final serviceInfoMap = serviceInfo.toMap();
  serviceInfoMap['coordenadasOrigen'] = GeoPoint(lat, lng);
  serviceInfoMap['coordenadasDestino'] = GeoPoint(
    serviceInfo.coordenadasDestino!.latitude,
    serviceInfo.coordenadasDestino!.longitude,
  );

  // 5) Subida de imágenes (solo paquetería)
  final List<String> imageUrls = [];
  if (tipo == 'paqueteria' && imagenes != null && imagenes.isNotEmpty) {
    for (final file in imagenes) {
      try {
        final original = img.decodeImage(file.bytes!);
        if (original == null) continue;

        final resized = img.copyResize(original, width: 800);
        final jpegBytes =
            Uint8List.fromList(img.encodeJpg(resized, quality: 85));

        final storageRef = FirebaseStorage.instance
            .ref()
            .child('users/$userId/uploads/${file.name}');
        await storageRef.putData(
          jpegBytes,
          SettableMetadata(contentType: 'image/jpeg'),
        );
        final url = await storageRef.getDownloadURL();
        imageUrls.add(url);
      } catch (e) {
        print('Error procesando imagen: $e');
      }
    }
  }

  // 6) Notificar a los conductores filtrados
  final notificationResults = await _notificarConductores(
    filteredDrivers,
    oneSignalAppId,
    oneSignalRestKey,
    androidChannelId,
    notifTitleEs,
    notifTitleEn,
    notifMsgEs,
    notifMsgEn,
    largeIconUrl,
  );

  if (notificationResults != null && notificationResults.isNotEmpty) {
    print('Errores en notificaciones: $notificationResults');
  }

  // 7) Escritura en batch
  try {
    final batch = firestore.batch();
    final servicioRef = firestore.collection('servicios').doc(servicioId);
    final oportunidadRef =
        firestore.collection('serviceOpportunities').doc(servicioId);

    final servicioData = {
      'precio_base': precioBase,
      'times': times.toMap(),
      'service_info': serviceInfoMap,
      'estado': 'Buscando conductor',
      'conductoresNotificados': filteredDrivers.map((d) => d.id).toList(),
      if (tipo == 'paqueteria' && imageUrls.isNotEmpty)
        'imagenesEnvio': imageUrls,
    };

    batch.set(servicioRef, servicioData);
    batch.set(oportunidadRef, {
      'id': servicioRef,
      'position': {
        'geopoint': GeoPoint(lat, lng),
        'geohash': center.hash,
      },
      'precio_base': precioBase,
      'times': times.toMap(),
      'servicio_info': serviceInfoMap,
    });

    await batch.commit();
  } catch (e) {
    print('🔥 ERROR al guardar servicio: $e');
    return 'Error: $e';
  }

  return 'Éxito';
}

/// Función auxiliar para notificar conductores usando tag "usuario"
Future<List<String>?> _notificarConductores(
  List<DocumentSnapshot> drivers,
  String oneSignalAppId,
  String oneSignalRestKey,
  String androidChannelId,
  String notifTitleEs,
  String notifTitleEn,
  String notifMsgEs,
  String notifMsgEn,
  String largeIconUrl,
) async {
  final Uri uri = Uri.parse('https://onesignal.com/api/v1/notifications');
  final headers = {
    'Content-Type': 'application/json; charset=utf-8',
    'Authorization': 'Basic $oneSignalRestKey',
  };

  List<String> errors = [];

  for (final doc in drivers) {
    final driverId = doc.id;
    final payload = {
      'app_id': oneSignalAppId,
      'headings': {
        'es': notifTitleEs,
        'en': notifTitleEn,
      },
      'contents': {
        'es': notifMsgEs,
        'en': notifMsgEn,
      },
      'large_icon': largeIconUrl,
      'ios_attachments': {'id1': largeIconUrl},
      'android_channel_id': androidChannelId,
      'priority': 10,
      'filters': [
        {'field': 'tag', 'key': 'id', 'relation': '=', 'value': driverId},
        {'operator': 'AND'},
        {'field': 'tag', 'key': 'rol', 'relation': '=', 'value': 'usuario'},
      ],
    };

    try {
      final res =
          await http.post(uri, headers: headers, body: jsonEncode(payload));
      if (res.statusCode < 200 || res.statusCode >= 300) {
        errors.add('Error notificando a $driverId: ${res.statusCode}');
      }
    } catch (e) {
      errors.add('Error notificando a $driverId: $e');
    }
  }

  return errors.isNotEmpty ? errors : null;
}
