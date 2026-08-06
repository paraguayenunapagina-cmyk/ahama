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

// IMPORTACIONES NECESARIAS
import 'dart:io';
import 'package:permission_handler/permission_handler.dart';

Future<bool> checkOverlayPermission() async {
  if (Platform.isAndroid) {
    // Con permission_handler 11.x, Permission.systemAlertWindow.status sigue existiendo
    final status = await Permission.systemAlertWindow.status;
    return status.isGranted;
  }
  // En iOS no aplica, devolvemos true
  return true;
}
