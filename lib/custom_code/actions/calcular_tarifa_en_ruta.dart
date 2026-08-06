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
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as maps;
import 'package:http/http.dart' as http;

/// Calcula la tarifa “en ruta” entre dos puntos:
/// - Elige siempre la ruta de menor distancia (aunque no sea la más rápida).
/// - Permite controlar el modo de viaje (driving, walking, etc.) desde un parámetro.
/// - Aplica tarifa mínima hasta 1 km; luego cobra por km excedente.
/// - Redondea al múltiplo de 50 más cercano.
///
/// Parámetros:
///  • latLngOrigen, latLngDestino: coordenadas origen y destino.
///  • zonaId, categoriaId: para leer de Firestore las tarifas.
///  • apiKey: clave de Google Maps Directions.
///  • tipo: "express" o "paqueteria".
///  • travelMode: "driving", "walking", "bicycling", "transit", etc.
Future<double> calcularTarifaEnRuta(
  LatLng latLngOrigen,
  LatLng latLngDestino,
  String zonaId,
  String categoriaId,
  String apiKey,
  String tipo,
  String travelMode, // nuevo parámetro para controlar mode
) async {
  try {
    // 1) Cargo la zona y sus tarifas desde Firestore
    final doc =
        await FirebaseFirestore.instance.collection('zonas').doc(zonaId).get();
    if (!doc.exists) return 0.0;
    final data = doc.data()!;

    // 2) Extraigo tarifaMinima y costoPorKm según tipo
    double tarifaMinima;
    double costoPorKm;
    if (tipo == 'paqueteria') {
      final tarifasPaq = data['tarifasPaqueteria'] as Map<String, dynamic>?;
      if (tarifasPaq == null || !tarifasPaq.containsKey(categoriaId)) {
        return 0.0;
      }
      final paq = tarifasPaq[categoriaId] as Map<String, dynamic>;
      tarifaMinima = (paq['tarifaMinima'] as num).toDouble();
      costoPorKm = (paq['costoPorKm'] as num).toDouble();
    } else {
      final tarifasExp = data['tarifas'] as Map<String, dynamic>?;
      if (tarifasExp == null || !tarifasExp.containsKey(categoriaId)) {
        return 0.0;
      }
      final exp = tarifasExp[categoriaId] as Map<String, dynamic>;
      tarifaMinima = (exp['tarifaMinima'] as num).toDouble();
      costoPorKm = (exp['costoPorKm'] as num).toDouble();
    }

    // 3) Llamada a Google Directions API pidiendo rutas alternativas
    if (apiKey.isEmpty) return 0.0;
    final origin = '${latLngOrigen.latitude},${latLngOrigen.longitude}';
    final dest = '${latLngDestino.latitude},${latLngDestino.longitude}';
    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/directions/json'
      '?origin=$origin'
      '&destination=$dest'
      '&alternatives=true'
      '&mode=$travelMode'
      '&key=$apiKey',
    );
    final resp = await http.get(url);
    if (resp.statusCode != 200) return 0.0;
    final body = json.decode(resp.body) as Map<String, dynamic>;
    if (body['status'] != 'OK') return 0.0;

    // 4) Selecciono la ruta de MENOR distancia
    final routes = body['routes'] as List<dynamic>;
    if (routes.isEmpty) return 0.0;
    final shortestLeg = routes
        .map((r) =>
            (r as Map<String, dynamic>)['legs'][0] as Map<String, dynamic>)
        .reduce((legA, legB) => (legA['distance']['value'] as int) <
                (legB['distance']['value'] as int)
            ? legA
            : legB);

    // 5) Extraigo distancia y cálculo de tarifa
    final distanceMeters = (shortestLeg['distance']['value'] as int);
    final distanceKm = distanceMeters / 1000.0;

    final rawPrice = (distanceKm <= 1.0)
        ? tarifaMinima
        : tarifaMinima + (costoPorKm * (distanceKm - 1.0));

    // 6) Redondeo al múltiplo de 50
    final rounded = (rawPrice / 50).round() * 50;
    return rounded.toDouble();
  } catch (_) {
    return 0.0;
  }
}
