// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class PositionStruct extends FFFirebaseStruct {
  PositionStruct({
    LatLng? geopoint,
    String? geohash,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _geopoint = geopoint,
        _geohash = geohash,
        super(firestoreUtilData);

  // "geopoint" field.
  LatLng? _geopoint;
  LatLng? get geopoint => _geopoint;
  set geopoint(LatLng? val) => _geopoint = val;

  bool hasGeopoint() => _geopoint != null;

  // "geohash" field.
  String? _geohash;
  String get geohash => _geohash ?? '';
  set geohash(String? val) => _geohash = val;

  bool hasGeohash() => _geohash != null;

  static PositionStruct fromMap(Map<String, dynamic> data) => PositionStruct(
        geopoint: data['geopoint'] as LatLng?,
        geohash: data['geohash'] as String?,
      );

  static PositionStruct? maybeFromMap(dynamic data) =>
      data is Map ? PositionStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'geopoint': _geopoint,
        'geohash': _geohash,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'geopoint': serializeParam(
          _geopoint,
          ParamType.LatLng,
        ),
        'geohash': serializeParam(
          _geohash,
          ParamType.String,
        ),
      }.withoutNulls;

  static PositionStruct fromSerializableMap(Map<String, dynamic> data) =>
      PositionStruct(
        geopoint: deserializeParam(
          data['geopoint'],
          ParamType.LatLng,
          false,
        ),
        geohash: deserializeParam(
          data['geohash'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'PositionStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PositionStruct &&
        geopoint == other.geopoint &&
        geohash == other.geohash;
  }

  @override
  int get hashCode => const ListEquality().hash([geopoint, geohash]);
}

PositionStruct createPositionStruct({
  LatLng? geopoint,
  String? geohash,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PositionStruct(
      geopoint: geopoint,
      geohash: geohash,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PositionStruct? updatePositionStruct(
  PositionStruct? position, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    position
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPositionStructData(
  Map<String, dynamic> firestoreData,
  PositionStruct? position,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (position == null) {
    return;
  }
  if (position.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && position.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final positionData = getPositionFirestoreData(position, forFieldValue);
  final nestedData = positionData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = position.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPositionFirestoreData(
  PositionStruct? position, [
  bool forFieldValue = false,
]) {
  if (position == null) {
    return {};
  }
  final firestoreData = mapToFirestore(position.toMap());

  // Add any Firestore field values
  mapToFirestore(position.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPositionListFirestoreData(
  List<PositionStruct>? positions,
) =>
    positions?.map((e) => getPositionFirestoreData(e, true)).toList() ?? [];
