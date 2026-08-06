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
import '/flutter_flow/lat_lng.dart';

/// Devuelve:
/// - el ID de la zona si `selectedPoint` cae dentro de algún polígono.
/// - "Fuera de zona" si no entra en ninguna.
/// - "error" si hay cualquier excepción.
Future<String> checkZoneForAddress(LatLng selectedPoint) async {
  try {
    final snapshot = await FirebaseFirestore.instance.collection('zonas').get();

    for (final doc in snapshot.docs) {
      // <-- aquí definimos data
      final data = doc.data();

      final rawCoords = data['coordenadas'] as List<dynamic>? ?? [];
      final polygon = rawCoords
          .map((e) => e is GeoPoint ? LatLng(e.latitude, e.longitude) : null)
          .whereType<LatLng>()
          .toList();

      if (polygon.length >= 3 && _pointInPolygon(selectedPoint, polygon)) {
        return doc.id;
      }
    }

    // Si no encajó en ninguna zona
    return 'Fuera de zona';
  } catch (e) {
    return 'error';
  }
}

/// Algoritmo ray-casting: devuelve true si pt está dentro de poly
bool _pointInPolygon(LatLng pt, List<LatLng> poly) {
  final x = pt.longitude, y = pt.latitude;
  var inside = false;
  for (var i = 0, j = poly.length - 1; i < poly.length; j = i++) {
    final xi = poly[i].longitude, yi = poly[i].latitude;
    final xj = poly[j].longitude, yj = poly[j].latitude;
    final intersect =
        ((yi > y) != (yj > y)) && (x < (xj - xi) * (y - yi) / (yj - yi) + xi);
    if (intersect) inside = !inside;
  }
  return inside;
}
