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

Future<void> cerrarDosBottomSheets(BuildContext context) async {
  // Cierra el primer bottom sheet si hay algo que cerrar
  if (Navigator.of(context).canPop()) {
    Navigator.of(context).pop();
    // Puedes incluir un pequeño retardo para asegurarte de que se procese el primer pop.
    await Future.delayed(Duration(milliseconds: 100));
  }
  // Intenta cerrar el segundo bottom sheet
  if (Navigator.of(context).canPop()) {
    Navigator.of(context).pop();
  }
}
