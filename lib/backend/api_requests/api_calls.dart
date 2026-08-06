import 'dart:convert';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class GooglePlacesDetailsCall {
  static Future<ApiCallResponse> call({
    String? placeId = '',
    String? key,
    String? sessionToken = '',
  }) async {
    key ??= FFDevEnvironmentValues().apiMaps;

    return ApiManager.instance.makeApiCall(
      callName: 'GooglePlacesDetails',
      apiUrl: 'https://maps.googleapis.com/maps/api/place/details/json',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'place_id': placeId,
        'key': key,
        'sessionToken': sessionToken,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static double? lat(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.result.geometry.location.lat''',
      ));
  static double? lng(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.result.geometry.location.lng''',
      ));
  static String? address(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.result.formatted_address''',
      ));
}

class PlacesAutocompleteCall {
  static Future<ApiCallResponse> call({
    String? query = '',
    List<String>? paisISOList,
    double? lat,
    double? lng,
    double? radius,
    String? sessionToken = '',
    String? googleApiKey,
  }) async {
    googleApiKey ??= FFDevEnvironmentValues().apiMaps;

    final paisISO = _serializeList(paisISOList);

    final ffApiRequestBody = '''
{
  "input": "${escapeStringForJson(query)}",
  "includedRegionCodes": [
    ${paisISO}
  ],
  "languageCode": "es",
  "origin": {
    "latitude": "${lat}",
    "longitude": "${lng}"
  },
  "locationBias": {
    "circle": {
      "center": {
        "latitude": "${lat}",
        "longitude": "${lng}"
      },
      "radius": "${radius}"
    }
  },
  "sessionToken": "${escapeStringForJson(sessionToken)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'PlacesAutocomplete',
      apiUrl: 'https://places.googleapis.com/v1/places:autocomplete',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'X-Goog-Api-Key': 'AIzaSyBR_RNPD59SpbBKaeo20zvHESRYlv7u5ek',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: true,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? textSecundario(dynamic response) => (getJsonField(
        response,
        r'''$.suggestions[:].placePrediction.text.text''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? placeid(dynamic response) => (getJsonField(
        response,
        r'''$.suggestions[:].placePrediction.placeId''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? textoInicial(dynamic response) => (getJsonField(
        response,
        r'''$.suggestions[:].placePrediction.structuredFormat.mainText.text''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<int>? metros(dynamic response) => (getJsonField(
        response,
        r'''$.suggestions[:].placePrediction.distanceMeters''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List? data(dynamic response) => getJsonField(
        response,
        r'''$.suggestions''',
        true,
      ) as List?;
}

class GetRouteDistanceCall {
  static Future<ApiCallResponse> call({
    String? origins = '',
    String? destinations = '',
    String? key = '',
    String? mode = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'GetRouteDistance',
      apiUrl: 'https://maps.googleapis.com/maps/api/distancematrix/json',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'origins': origins,
        'destinations': destinations,
        'mode': mode,
        'key': key,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? kms(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.rows[:].elements[:].distance.text''',
      ));
  static String? tiempo(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.rows[:].elements[:].duration.text''',
      ));
  static int? meters(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.rows[:].elements[:].distance.value''',
      ));
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
