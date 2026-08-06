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

import '/backend/schema/servicios_record.dart'; // Modelo generado por FlutterFlow
import 'package:cloud_firestore/cloud_firestore.dart';

/// Convierte recursivamente LatLng (de FlutterFlow) → GeoPoint (Firestore)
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

/// Cancela un servicio de transporte.
///
/// Toma el documento completo del servicio activo y lo mueve a historial con:
/// - estado = "Cancelado"
/// - times.fecha_cancelado = servidorTimestamp
/// - campo cancelacion del tipo DataType "cancelacion" con:
///     motivo: String
///     cancelador: DocumentReference (users)
///     tipoCancelador: String
///
/// Luego borra el documento original en "servicios" y limpia el id en infoConductor.
///
/// Parámetros:
/// - servicioData: ServiciosRecord?  (documento activo)
/// - motivo: String                  (razón de la cancelación)
/// - cancelador: DocumentReference   (referencia al usuario que cancela)
/// - tipoCancelador: String          ("conductor" o "pasajero")
///
/// Retorna: Future<bool> → true si commit OK, false en error.
Future<bool> cancelarServicioTransporte(
  ServiciosRecord? servicioData,
  String motivo,
  DocumentReference cancelador,
  String tipoCancelador,
) async {
  if (servicioData == null) {
    return false;
  }

  final db = FirebaseFirestore.instance;
  final batch = db.batch();
  final now = FieldValue.serverTimestamp();

  try {
    // 1. Sanitizamos y extraemos datos
    final raw = servicioData.snapshotData;
    var data =
        Map<String, dynamic>.from(_sanitizeData(raw) as Map<String, dynamic>);
    data.remove('contraofertas');

    // Excluir calificación de data_conductor
    if (data.containsKey('data_conductor') &&
        data['data_conductor'] is Map<String, dynamic>) {
      (data['data_conductor'] as Map<String, dynamic>).remove('calificacion');
    }
    // Excluir ratingUsuario de service_info
    if (data.containsKey('service_info') &&
        data['service_info'] is Map<String, dynamic>) {
      (data['service_info'] as Map<String, dynamic>).remove('ratingUsuario');
    }

    // 2. Referencias
    final servicioRef = servicioData.reference;
    final idConductorRef = data['idconductor'] as DocumentReference;

    // 3. Preparamos historial
    final newId = db.collection('servicios_historial').doc().id;
    final histRef = db.collection('servicios_historial').doc(newId);

    // 4. Creamos objeto de cancelación
    final cancelObj = {
      'motivo': motivo,
      'cancelador': cancelador,
      'tipoCancelador': tipoCancelador,
    };

    // 5. Set en historial con estado, times, cancelacion
    batch.set(histRef, {
      ...data,
      'estado': 'Cancelado',
      'cancelacion': cancelObj,
      'times': {
        ...(data['times'] as Map<String, dynamic>? ?? {}),
        'fecha_cancelado': now,
      },
    });

    // 6. Borramos servicio activo
    batch.delete(servicioRef);

    // 7. Limpiamos flag de servicio en conductor
    batch.update(idConductorRef, {
      'infoConductor.idservicio': FieldValue.delete(),
    });

    // 8. Commit batch
    await batch.commit();
    return true;
  } catch (_) {
    return false;
  }
}
