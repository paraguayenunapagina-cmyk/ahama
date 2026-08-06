// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class CancelacionStruct extends FFFirebaseStruct {
  CancelacionStruct({
    String? motivo,
    DocumentReference? cancelador,
    String? tipoCancelador,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _motivo = motivo,
        _cancelador = cancelador,
        _tipoCancelador = tipoCancelador,
        super(firestoreUtilData);

  // "motivo" field.
  String? _motivo;
  String get motivo => _motivo ?? '';
  set motivo(String? val) => _motivo = val;

  bool hasMotivo() => _motivo != null;

  // "cancelador" field.
  DocumentReference? _cancelador;
  DocumentReference? get cancelador => _cancelador;
  set cancelador(DocumentReference? val) => _cancelador = val;

  bool hasCancelador() => _cancelador != null;

  // "tipoCancelador" field.
  String? _tipoCancelador;
  String get tipoCancelador => _tipoCancelador ?? '';
  set tipoCancelador(String? val) => _tipoCancelador = val;

  bool hasTipoCancelador() => _tipoCancelador != null;

  static CancelacionStruct fromMap(Map<String, dynamic> data) =>
      CancelacionStruct(
        motivo: data['motivo'] as String?,
        cancelador: data['cancelador'] as DocumentReference?,
        tipoCancelador: data['tipoCancelador'] as String?,
      );

  static CancelacionStruct? maybeFromMap(dynamic data) => data is Map
      ? CancelacionStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'motivo': _motivo,
        'cancelador': _cancelador,
        'tipoCancelador': _tipoCancelador,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'motivo': serializeParam(
          _motivo,
          ParamType.String,
        ),
        'cancelador': serializeParam(
          _cancelador,
          ParamType.DocumentReference,
        ),
        'tipoCancelador': serializeParam(
          _tipoCancelador,
          ParamType.String,
        ),
      }.withoutNulls;

  static CancelacionStruct fromSerializableMap(Map<String, dynamic> data) =>
      CancelacionStruct(
        motivo: deserializeParam(
          data['motivo'],
          ParamType.String,
          false,
        ),
        cancelador: deserializeParam(
          data['cancelador'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['users'],
        ),
        tipoCancelador: deserializeParam(
          data['tipoCancelador'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'CancelacionStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CancelacionStruct &&
        motivo == other.motivo &&
        cancelador == other.cancelador &&
        tipoCancelador == other.tipoCancelador;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([motivo, cancelador, tipoCancelador]);
}

CancelacionStruct createCancelacionStruct({
  String? motivo,
  DocumentReference? cancelador,
  String? tipoCancelador,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    CancelacionStruct(
      motivo: motivo,
      cancelador: cancelador,
      tipoCancelador: tipoCancelador,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

CancelacionStruct? updateCancelacionStruct(
  CancelacionStruct? cancelacion, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    cancelacion
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addCancelacionStructData(
  Map<String, dynamic> firestoreData,
  CancelacionStruct? cancelacion,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (cancelacion == null) {
    return;
  }
  if (cancelacion.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && cancelacion.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final cancelacionData =
      getCancelacionFirestoreData(cancelacion, forFieldValue);
  final nestedData =
      cancelacionData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = cancelacion.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getCancelacionFirestoreData(
  CancelacionStruct? cancelacion, [
  bool forFieldValue = false,
]) {
  if (cancelacion == null) {
    return {};
  }
  final firestoreData = mapToFirestore(cancelacion.toMap());

  // Add any Firestore field values
  mapToFirestore(cancelacion.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getCancelacionListFirestoreData(
  List<CancelacionStruct>? cancelacions,
) =>
    cancelacions?.map((e) => getCancelacionFirestoreData(e, true)).toList() ??
    [];
