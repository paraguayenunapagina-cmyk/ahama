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

/// Devuelve la URL de checkout de Tilopay (login + processPayment).
/// Recibe como parámetro `returnData` tu ID de usuario en texto plano,
/// lo convierte a Base64 y lo envía en el campo `returnData`.
Future<String> getTiloPayUrl(
  String apiuser,
  String password,
  String hashVersion,
  String shipToTelephone,
  String shipToCountry,
  String shipToZipPostCode,
  String shipToState,
  String shipToCity,
  String shipToAddress2,
  String shipToAddress,
  String shipToLastName,
  String shipToFirstName,
  String returnData, // <-- aquí recibe el user ID en texto plano
  String platform,
  String subscription,
  String capture,
  String orderNumber,
  String billToEmail,
  String billToTelephone,
  String billToCountry,
  String billToZipPostCode,
  String billToState,
  String billToCity,
  String billToAddress2,
  String billToAddress,
  String billToLastName,
  String billToFirstName,
  String key,
  double amount,
  String currency,
  String redirect,
) async {
  try {
    // 1) Login (solo apiuser y password)
    final loginRes = await http.post(
      Uri.parse('https://app.tilopay.com/api/v1/login'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': '*/*',
      },
      body: jsonEncode({
        'apiuser': apiuser,
        'password': password,
      }),
    );
    if (loginRes.statusCode != 200) return 'error';
    final loginJson = jsonDecode(loginRes.body) as Map<String, dynamic>;
    final token = loginJson['access_token'] as String?;
    if (token == null) return 'error';

    // Convierte el user ID a Base64
    final encoded = base64Encode(utf8.encode(returnData));

    // 2) processPayment con los campos EXACTAMENTE en el orden indicado
    final payRes = await http.post(
      Uri.parse('https://app.tilopay.com/api/v1/processPayment'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': '*/*',
        'Authorization': 'bearer $token',
      },
      body: jsonEncode({
        'hashVersion': hashVersion,
        'shipToTelephone': shipToTelephone,
        'shipToCountry': shipToCountry,
        'shipToZipPostCode': shipToZipPostCode,
        'shipToState': shipToState,
        'shipToCity': shipToCity,
        'shipToAddress2': shipToAddress2,
        'shipToAddress': shipToAddress,
        'shipToLastName': shipToLastName,
        'shipToFirstName': shipToFirstName,
        'returnData': encoded, // <-- Base64 del user ID
        'platform': platform,
        'subscription': subscription,
        'capture': capture,
        'orderNumber': orderNumber,
        'billToEmail': billToEmail,
        'billToTelephone': billToTelephone,
        'billToCountry': billToCountry,
        'billToZipPostCode': billToZipPostCode,
        'billToState': billToState,
        'billToCity': billToCity,
        'billToAddress2': billToAddress2,
        'billToAddress': billToAddress,
        'billToLastName': billToLastName,
        'billToFirstName': billToFirstName,
        'key': key,
        'amount': amount,
        'currency': currency,
        'redirect': redirect,
      }),
    );
    if (payRes.statusCode != 200) return 'error';
    final payJson = jsonDecode(payRes.body) as Map<String, dynamic>;
    return (payJson['url'] as String?) ?? 'error';
  } catch (_) {
    return 'error';
  }
}
