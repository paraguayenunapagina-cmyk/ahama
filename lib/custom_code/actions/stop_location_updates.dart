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

import '/custom_code/actions/index.dart';
import '/flutter_flow/custom_functions.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../tracking_service.dart'; // ruta relativa al Code File

Future<bool> stopLocationUpdates(String driverId) async {
  try {
    // 1. Deshabilitar modo background en la instancia compartida
    await TrackingService.locationService.enableBackgroundMode(enable: false);

    // 2. Cancelar el stream solo si existe
    if (TrackingService.subscription != null) {
      await TrackingService.subscription!.cancel();
      TrackingService.subscription = null;
      TrackingService.previousLocation = null;
    }

    // 3. Batch Firestore: borrar registro y desconectar usuario
    final firestore = FirebaseFirestore.instance;
    final batch = firestore.batch();
    batch.delete(firestore.collection('driverLocations').doc(driverId));
    batch.update(
      firestore.collection('users').doc(driverId),
      {'infoConductor.conectado': false},
    );
    await batch.commit();

    // 4. Limpiar flag local
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isTracking', false);

    return true;
  } catch (e) {
    print("Error al desconectar: $e");
    return false;
  }
}
