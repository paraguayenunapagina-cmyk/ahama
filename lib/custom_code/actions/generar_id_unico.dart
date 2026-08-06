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

// file: /custom_code/actions/index.dart

import 'dart:math';

/// Genera un ID aleatorio de 20 caracteres (letras mayúsculas, minúsculas y dígitos),
/// muy difícil de repetir, y lo retorna como String.
Future<String> generarIdUnico() async {
  const length = 20;
  const chars =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
  final rand = Random.secure();
  final id = List.generate(
    length,
    (_) => chars[rand.nextInt(chars.length)],
  ).join();
  return id;
}
