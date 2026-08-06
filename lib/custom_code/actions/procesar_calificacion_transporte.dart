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

import '/flutter_flow/custom_functions.dart';

// Modelos y Firestore
import '/backend/schema/servicios_record.dart';
import '/flutter_flow/lat_lng.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// HTTP y JSON
import 'dart:convert';
import 'package:http/http.dart' as http;

/// Convierte recursivamente LatLng → GeoPoint
dynamic _sanitizeData(dynamic value) {
  if (value is LatLng) {
    return GeoPoint(value.latitude, value.longitude);
  } else if (value is Map<String, dynamic>) {
    return value.map((k, v) => MapEntry(k, _sanitizeData(v)));
  } else if (value is List) {
    return value.map(_sanitizeData).toList();
  }
  return value;
}

/// Procesa la calificación y añade la distancia en servicios_historial
Future<bool> procesarCalificacionTransporte(
  ServiciosRecord? servicioData,
  String tipo,
  int calificacion,
  String comentario,
  double porcentajeComision, // ← usamos este parámetro existente
  String? califDocId,
  DocumentReference? conductorRefParam,
  String nombre,
  String apiKey, // Clave de Google Directions API
) async {
  final db = FirebaseFirestore.instance;
  final batch = db.batch();
  final now = FieldValue.serverTimestamp();

  try {
    if (tipo == 'conductor') {
      if (servicioData == null) return false;

      // 1) Extraer raw y coordenadas de origen/destino
      final raw = servicioData.snapshotData as Map<String, dynamic>;
      final svcInfo = raw['service_info'] as Map<String, dynamic>;
      final LatLng origen = svcInfo['coordenadasOrigen'] as LatLng;
      final LatLng destino = svcInfo['coordenadasDestino'] as LatLng;

      // 2) Calcular distancia en ruta
      final originParam = '${origen.latitude},${origen.longitude}';
      final destinationParam = '${destino.latitude},${destino.longitude}';
      final url = Uri.parse(
        'https://maps.googleapis.com/maps/api/directions/json?'
        'origin=$originParam&destination=$destinationParam&key=$apiKey',
      );
      String distancia;
      try {
        final response = await http.get(url);
        if (response.statusCode != 200) {
          distancia = 'Error HTTP: ${response.statusCode}';
        } else {
          final data = json.decode(response.body);
          if (data['status'] == 'OK' &&
              data['routes'] != null &&
              (data['routes'] as List).isNotEmpty) {
            distancia = data['routes'][0]['legs'][0]['distance']['text'];
          } else {
            final status = data['status'] ?? 'SIN_DATOS';
            distancia = 'Sin ruta (Estado API: $status)';
          }
        }
      } catch (e) {
        distancia = 'Error: $e';
      }

      // 3) Sanitizar resto de datos
      var data = Map<String, dynamic>.from(
          _sanitizeData(servicioData.snapshotData) as Map<String, dynamic>);
      data.remove('contraofertas');

      // 3.1) Extraer imagenesEnvio si existe y no está vacío
      List<dynamic>? imagenesEnvioList;
      if (data.containsKey('imagenesEnvio') &&
          data['imagenesEnvio'] is List &&
          (data['imagenesEnvio'] as List).isNotEmpty) {
        imagenesEnvioList = data['imagenesEnvio'] as List<dynamic>;
      }

      final servicioRef = servicioData.reference;
      final idConductorRef = data['idconductor'] as DocumentReference;
      final idPasajeroRef = (data['service_info']
          as Map<String, dynamic>)['idUsuario'] as DocumentReference;

      // 4) Preparar referencias
      final newId = db.collection('servicios_historial').doc().id;
      final histRef = db.collection('servicios_historial').doc(newId);
      final calRef = db.collection('calificaciones').doc(newId);

      final calDoc = <String, dynamic>{
        'idservicio': histRef,
        'fecha': now,
        'ratingPasajero': calificacion,
        'idpasajero': idPasajeroRef,
        'nombreConductor': nombre,
        if (comentario.isNotEmpty) 'comentarioPasajero': comentario,
      };

      // 5) Operaciones de batch para 'conductor'
      batch.update(idPasajeroRef, {
        'calificacion.suma': FieldValue.increment(calificacion),
        'calificacion.total': FieldValue.increment(1),
        'calificacion.cantidadViajes': FieldValue.increment(1),
      });
      batch.set(histRef, {
        ...data,
        'estado': 'Finalizado',
        'calificacion': calDoc,
        'times': {
          ...(data['times'] as Map<String, dynamic>? ?? {}),
          'fecha_concluido': now,
        },
        'distancia': distancia,
        'porcentajeComision': porcentajeComision,
        if (imagenesEnvioList != null) 'imagenesEnvio': imagenesEnvioList,
      });
      batch.delete(servicioRef);
      batch.update(idConductorRef, {
        'infoConductor.idservicio': FieldValue.delete(),
      });
      batch.set(calRef, {'data': calDoc});

      final precioBase = (data['precio_base'] as num).toDouble();
      final comision = precioBase * porcentajeComision / 100;
      batch.update(idConductorRef, {
        'balance': FieldValue.increment(-comision),
      });
      final movCom = db.collection('movimientos').doc();
      batch.set(movCom, {
        'valor': comision,
        'fecha': now,
        'idusuario': idConductorRef,
        'tipo': 'Comisión',
      });
      final movGan = db.collection('movimientos').doc();
      batch.set(movGan, {
        'valor': precioBase,
        'fecha': now,
        'idusuario': idConductorRef,
        'tipo': 'Ganancia',
      });
    } else if (tipo == 'pasajero') {
      if (califDocId == null || conductorRefParam == null) return false;

      // 1) Actualizar documento en 'calificaciones'
      final calRef = db.collection('calificaciones').doc(califDocId);
      batch.update(calRef, {
        'data.ratingConductor': calificacion,
        'data.idconductor': conductorRefParam,
        'data.nombrePasajero': nombre,
        if (comentario.isNotEmpty) 'data.comentarioConductor': comentario,
      });

      // 2) Actualizar agregados en 'infoConductor'
      batch.update(conductorRefParam, {
        'infoConductor.calificacion.suma': FieldValue.increment(calificacion),
        'infoConductor.calificacion.total': FieldValue.increment(1),
        'infoConductor.calificacion.cantidadViajes': FieldValue.increment(1),
      });

      // 3) Actualizar en 'servicios_historial'
      final histRef = db.collection('servicios_historial').doc(califDocId);
      batch.update(histRef, {
        'calificacion.ratingConductor': calificacion,
        'calificacion.idconductor': conductorRefParam,
        'calificacion.nombrePasajero': nombre,
        if (comentario.isNotEmpty)
          'calificacion.comentarioConductor': comentario,
      });
    } else {
      return false;
    }

    await batch.commit();
    return true;
  } catch (e) {
    return false;
  }
}
// End custom action code
