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

import 'package:http/http.dart' as http;
import 'dart:convert';

Future<bool> verifyTwilioVerifyOtp(
  String phoneNumber,
  String smsCode,
  String accountSid,
  String authToken,
  String serviceSid,
) async {
  try {
    // Construir la URL del endpoint
    final url = Uri.parse(
      'https://verify.twilio.com/v2/Services/$serviceSid/VerificationCheck',
    );

    // Codificar las credenciales para Basic Auth
    final credentials = base64Encode(utf8.encode('$accountSid:$authToken'));
    final headers = {
      'Authorization': 'Basic $credentials',
      'Content-Type': 'application/x-www-form-urlencoded',
    };

    // Preparar el cuerpo de la solicitud
    final body = {
      'To': phoneNumber,
      'Code': smsCode,
    };

    // Realizar la petición POST
    final response = await http.post(
      url,
      headers: headers,
      body: body,
    );

    // Verificar el código de estado
    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      return responseData['status'] == 'approved';
    } else {
      print('Error en verificación OTP - Status: ${response.statusCode}');
      print('Response body: ${response.body}');
      return false;
    }
  } catch (e) {
    print('Excepción al verificar OTP: $e');
    return false;
  }
}
