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

// Automatic flutterflow imports

import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

Future<String> gestionarCategoria(
  BuildContext context,
  String nombre,
  String nombreIngles,
  String imagenUrl,
  String tipo,
  int index,
) async {
  final logs = StringBuffer();
  logs.writeln('Iniciando gestión de categoría');
  logs.writeln(
      'Parámetros: nombre=$nombre, nombreIngles=$nombreIngles, imagenUrl=$imagenUrl, tipo=$tipo, index=$index');

  try {
    final firestore = FirebaseFirestore.instance;
    final categoriasRef = firestore.collection('categorias').limit(1);
    final querySnapshot = await categoriasRef.get();

    logs.writeln('Documentos encontrados: ${querySnapshot.docs.length}');

    final nuevaCat = {
      'nombre': nombre,
      'nombre_ingles': nombreIngles,
      'src': imagenUrl,
      'id': Uuid().v4(),
      'estado': true,
    };

    if (querySnapshot.docs.isEmpty) {
      if (tipo == 'actualizar') {
        logs.writeln('ERROR: No existe documento para actualizar');
      } else if (tipo == 'nueva') {
        await firestore.collection('categorias').add({
          'registradas': [nuevaCat]
        });
        logs.writeln('Nueva categoría creada en documento nuevo');
      }
    } else {
      final doc = querySnapshot.docs.first;
      final data = doc.data() as Map<String, dynamic>;
      final regs = List<dynamic>.from(data['registradas'] ?? []);

      if (tipo == 'nueva') {
        await doc.reference.update({
          'registradas': FieldValue.arrayUnion([nuevaCat])
        });
        logs.writeln('Nueva categoría agregada al array existente');
      } else if (tipo == 'actualizar') {
        if (index < 0 || index >= regs.length) {
          logs.writeln(
              'ERROR: Índice $index fuera de rango (0-${regs.length - 1})');
        } else {
          regs[index] = nuevaCat;
          await doc.reference.update({'registradas': regs});
          logs.writeln('Categoría actualizada en posición $index');
        }
      } else {
        logs.writeln('ERROR: Tipo de operación inválido: $tipo');
      }
    }
  } catch (e) {
    logs.writeln('EXCEPCIÓN: $e');
  }

  // Mostrar logs en consola para depuración
  debugPrint(logs.toString());

  return logs.toString();
}
