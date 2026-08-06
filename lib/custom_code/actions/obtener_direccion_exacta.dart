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

import 'dart:convert';
import 'package:http/http.dart' as http;
import '/flutter_flow/lat_lng.dart';

/// Custom Action: recibe un LatLng y tu API key (`api`), devuelve la dirección exacta en español.
/// En caso de error, retorna un string con los logs de diagnóstico.
Future<String> obtenerDireccionExacta(
  LatLng coordenadas,
  String api, // ahora se llama `api`
) async {
  String debugLog = '';

  // 1. Verificar API key
  if (api.isEmpty) {
    return 'ERROR: api vacía';
  }
  debugLog += 'API recibida correctamente\n';

  // 2. Descomponer LatLng
  final lat = coordenadas.latitude;
  final lng = coordenadas.longitude;
  debugLog += 'Coordenadas: lat=$lat, lng=$lng\n';

  // 3. Construir la petición
  final uri = Uri.https(
    'maps.googleapis.com',
    '/maps/api/geocode/json',
    {
      'latlng': '$lat,$lng',
      'result_type': 'street_address',
      'language': 'es',
      'key': api, // uso directo del argumento
    },
  );
  debugLog += 'URI: $uri\n';

  try {
    // 4. Ejecutar la petición HTTP GET
    final res = await http.get(uri);
    debugLog += 'HTTP status: ${res.statusCode}\n';
    debugLog += 'Response body: ${res.body}\n';

    if (res.statusCode != 200) {
      return 'ERROR HTTP:\n$debugLog';
    }

    // 5. Parsear el JSON
    final jsonData = json.decode(res.body) as Map<String, dynamic>;
    final status = jsonData['status'] as String? ?? 'NO_STATUS';
    debugLog += 'Google API status: $status\n';

    if (status != 'OK') {
      return 'ERROR API:\n$debugLog';
    }

    final results = jsonData['results'] as List<dynamic>;
    debugLog += 'Cantidad de resultados: ${results.length}\n';

    if (results.isEmpty) {
      return 'ERROR: Sin resultados\n$debugLog';
    }

    // 6. Obtener y retornar la dirección
    final address = results[0]['formatted_address'] as String;
    debugLog += 'Dirección encontrada: $address\n';
    return address;
  } catch (e, stack) {
    debugLog += 'EXCEPCIÓN: $e\nStackTrace: $stack\n';
    return 'ERROR EXCEPCIÓN:\n$debugLog';
  }
}
