// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class EmergenciaStruct extends FFFirebaseStruct {
  EmergenciaStruct({
    LatLng? coordenadas,
    String? direccion,
    String? reporte,
    DateTime? fecha,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _coordenadas = coordenadas,
        _direccion = direccion,
        _reporte = reporte,
        _fecha = fecha,
        super(firestoreUtilData);

  // "coordenadas" field.
  LatLng? _coordenadas;
  LatLng? get coordenadas => _coordenadas;
  set coordenadas(LatLng? val) => _coordenadas = val;

  bool hasCoordenadas() => _coordenadas != null;

  // "direccion" field.
  String? _direccion;
  String get direccion => _direccion ?? '';
  set direccion(String? val) => _direccion = val;

  bool hasDireccion() => _direccion != null;

  // "reporte" field.
  String? _reporte;
  String get reporte => _reporte ?? '';
  set reporte(String? val) => _reporte = val;

  bool hasReporte() => _reporte != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  set fecha(DateTime? val) => _fecha = val;

  bool hasFecha() => _fecha != null;

  static EmergenciaStruct fromMap(Map<String, dynamic> data) =>
      EmergenciaStruct(
        coordenadas: data['coordenadas'] as LatLng?,
        direccion: data['direccion'] as String?,
        reporte: data['reporte'] as String?,
        fecha: data['fecha'] as DateTime?,
      );

  static EmergenciaStruct? maybeFromMap(dynamic data) => data is Map
      ? EmergenciaStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'coordenadas': _coordenadas,
        'direccion': _direccion,
        'reporte': _reporte,
        'fecha': _fecha,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'coordenadas': serializeParam(
          _coordenadas,
          ParamType.LatLng,
        ),
        'direccion': serializeParam(
          _direccion,
          ParamType.String,
        ),
        'reporte': serializeParam(
          _reporte,
          ParamType.String,
        ),
        'fecha': serializeParam(
          _fecha,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static EmergenciaStruct fromSerializableMap(Map<String, dynamic> data) =>
      EmergenciaStruct(
        coordenadas: deserializeParam(
          data['coordenadas'],
          ParamType.LatLng,
          false,
        ),
        direccion: deserializeParam(
          data['direccion'],
          ParamType.String,
          false,
        ),
        reporte: deserializeParam(
          data['reporte'],
          ParamType.String,
          false,
        ),
        fecha: deserializeParam(
          data['fecha'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'EmergenciaStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is EmergenciaStruct &&
        coordenadas == other.coordenadas &&
        direccion == other.direccion &&
        reporte == other.reporte &&
        fecha == other.fecha;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([coordenadas, direccion, reporte, fecha]);
}

EmergenciaStruct createEmergenciaStruct({
  LatLng? coordenadas,
  String? direccion,
  String? reporte,
  DateTime? fecha,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    EmergenciaStruct(
      coordenadas: coordenadas,
      direccion: direccion,
      reporte: reporte,
      fecha: fecha,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

EmergenciaStruct? updateEmergenciaStruct(
  EmergenciaStruct? emergencia, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    emergencia
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addEmergenciaStructData(
  Map<String, dynamic> firestoreData,
  EmergenciaStruct? emergencia,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (emergencia == null) {
    return;
  }
  if (emergencia.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && emergencia.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final emergenciaData = getEmergenciaFirestoreData(emergencia, forFieldValue);
  final nestedData = emergenciaData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = emergencia.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getEmergenciaFirestoreData(
  EmergenciaStruct? emergencia, [
  bool forFieldValue = false,
]) {
  if (emergencia == null) {
    return {};
  }
  final firestoreData = mapToFirestore(emergencia.toMap());

  // Add any Firestore field values
  mapToFirestore(emergencia.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getEmergenciaListFirestoreData(
  List<EmergenciaStruct>? emergencias,
) =>
    emergencias?.map((e) => getEmergenciaFirestoreData(e, true)).toList() ?? [];
