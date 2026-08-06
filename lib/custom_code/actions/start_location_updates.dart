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

import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:location/location.dart' as loc;
import 'package:permission_handler/permission_handler.dart' as ph;
import 'package:geoflutterfire_plus/geoflutterfire_plus.dart' as gf;
import 'package:shared_preferences/shared_preferences.dart';
import '../tracking_service.dart'; // ruta relativa al Code File

/// Conecta al conductor en foreground y background.
/// Retorna uno de:
///  • "Conductor conectado"
///  • "Falta permisos de notificación"
///  • "Falta permisos de ubicación"
///  • "Error al conectar"
///  • "Error al conectar: documento no creado"
Future<String> startLocationUpdates(
  String driverId,
  String categoria,
  DocumentReference idDriver,
  String nombre,
  String fotoVehiculo,
  bool paqueteria, // campo booleano extra
  int updateDistance, // metros mínimos para enviar update
  int updateInterval, // ignorado
) async {
  // 0. Si ya está activo, consideramos conectado
  if (TrackingService.subscription != null) {
    return "Conductor conectado";
  }

  // 1. Permiso de notificaciones (Android 13+ / iOS)
  var notifStatus = await ph.Permission.notification.status;
  if (notifStatus.isDenied || notifStatus.isRestricted) {
    notifStatus = await ph.Permission.notification.request();
  }
  if (!notifStatus.isGranted) {
    await ph.openAppSettings();
    return "Falta permisos de notificación";
  }

  // 2. Servicio de ubicación
  final locService = TrackingService.locationService;
  if (!await locService.serviceEnabled()) {
    if (!await locService.requestService()) {
      return "Error al conectar";
    }
  }

  // 3. Permiso “While In Use”
  var permiso = await locService.hasPermission();
  if (permiso == loc.PermissionStatus.denied) {
    permiso = await locService.requestPermission();
  }
  if (permiso != loc.PermissionStatus.granted) {
    await ph.openAppSettings();
    return "Falta permisos de ubicación";
  }

  // 4. Permiso “Always” (Background)
  var bgStatus = await ph.Permission.locationAlways.status;
  if (!bgStatus.isGranted) {
    bgStatus = await ph.Permission.locationAlways.request();
  }
  if (!bgStatus.isGranted) {
    await ph.openAppSettings();
    return "Falta permisos de ubicación";
  }

  // 5. Habilitar modo background
  if (!await locService.enableBackgroundMode(enable: true)) {
    return "Error al conectar";
  }

  // 6. Configurar solo por distancia
  await locService.changeSettings(
    accuracy: loc.LocationAccuracy.high,
    distanceFilter: updateDistance.toDouble(),
    interval: 0,
  );

  // 7. Posición inicial y batch
  try {
    final initial = await locService.getLocation();
    TrackingService.previousLocation = initial;

    final firestore = FirebaseFirestore.instance;
    final batch = firestore.batch();
    final driverRef = firestore.collection('driverLocations').doc(driverId);
    final userRef = firestore.collection('users').doc(driverId);

    final geoPoint = gf.GeoFirePoint(
      GeoPoint(initial.latitude!, initial.longitude!),
    );

    batch.set(
      driverRef,
      {
        'position': geoPoint.data,
        'categoria': categoria,
        'idDriver': idDriver,
        'nombre': nombre,
        'fotoVehiculo': fotoVehiculo,
        'paqueteria': paqueteria,
        'driverId': driverId,
        'timestamp': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
    batch.update(userRef, {'infoConductor.conectado': true});
    await batch.commit();

    final doc = await driverRef.get();
    if (!doc.exists) {
      return "Error al conectar: documento no creado";
    }
  } catch (_) {
    return "Error al conectar: documento no creado";
  }

  // 8. Listener de ubicación
  try {
    TrackingService.subscription = locService.onLocationChanged.listen(
      (current) async {
        TrackingService.previousLocation = current;
        final gfPoint = gf.GeoFirePoint(
          GeoPoint(current.latitude!, current.longitude!),
        );
        await FirebaseFirestore.instance
            .collection('driverLocations')
            .doc(driverId)
            .set({
          'position': gfPoint.data,
          'timestamp': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      },
    );
  } catch (_) {
    return "Error al conectar";
  }

  // 9. Flag local
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isTracking', true);
  } catch (_) {}

  return "Conductor conectado";
}
