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

import 'package:http/http.dart' as http;
import 'dart:convert';

Future<bool> sendTwilioVerifyOtp(
  String phoneNumber,
  String accountSid,
  String authToken,
  String serviceSid,
) async {
  try {
    final url = Uri.parse(
      'https://verify.twilio.com/v2/Services/$serviceSid/Verifications',
    );

    final credentials = base64Encode(utf8.encode('$accountSid:$authToken'));
    final headers = {
      'Authorization': 'Basic $credentials',
      'Content-Type': 'application/x-www-form-urlencoded',
    };

    final response = await http.post(
      url,
      headers: headers,
      body: {
        'To': phoneNumber,
        'Channel': 'sms',
      },
    );

    if (response.statusCode == 201) {
      return true;
    } else {
      print('Twilio Error - Status: ${response.statusCode}');
      print('Twilio Response: ${response.body}');
      return false;
    }
  } catch (e) {
    print('Twilio Exception: $e');
    return false;
  }
}
