// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class CalificacionStruct extends FFFirebaseStruct {
  CalificacionStruct({
    int? suma,
    int? total,
    int? cantidadViajes,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _suma = suma,
        _total = total,
        _cantidadViajes = cantidadViajes,
        super(firestoreUtilData);

  // "suma" field.
  int? _suma;
  int get suma => _suma ?? 0;
  set suma(int? val) => _suma = val;

  void incrementSuma(int amount) => suma = suma + amount;

  bool hasSuma() => _suma != null;

  // "total" field.
  int? _total;
  int get total => _total ?? 0;
  set total(int? val) => _total = val;

  void incrementTotal(int amount) => total = total + amount;

  bool hasTotal() => _total != null;

  // "cantidadViajes" field.
  int? _cantidadViajes;
  int get cantidadViajes => _cantidadViajes ?? 0;
  set cantidadViajes(int? val) => _cantidadViajes = val;

  void incrementCantidadViajes(int amount) =>
      cantidadViajes = cantidadViajes + amount;

  bool hasCantidadViajes() => _cantidadViajes != null;

  static CalificacionStruct fromMap(Map<String, dynamic> data) =>
      CalificacionStruct(
        suma: castToType<int>(data['suma']),
        total: castToType<int>(data['total']),
        cantidadViajes: castToType<int>(data['cantidadViajes']),
      );

  static CalificacionStruct? maybeFromMap(dynamic data) => data is Map
      ? CalificacionStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'suma': _suma,
        'total': _total,
        'cantidadViajes': _cantidadViajes,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'suma': serializeParam(
          _suma,
          ParamType.int,
        ),
        'total': serializeParam(
          _total,
          ParamType.int,
        ),
        'cantidadViajes': serializeParam(
          _cantidadViajes,
          ParamType.int,
        ),
      }.withoutNulls;

  static CalificacionStruct fromSerializableMap(Map<String, dynamic> data) =>
      CalificacionStruct(
        suma: deserializeParam(
          data['suma'],
          ParamType.int,
          false,
        ),
        total: deserializeParam(
          data['total'],
          ParamType.int,
          false,
        ),
        cantidadViajes: deserializeParam(
          data['cantidadViajes'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'CalificacionStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CalificacionStruct &&
        suma == other.suma &&
        total == other.total &&
        cantidadViajes == other.cantidadViajes;
  }

  @override
  int get hashCode => const ListEquality().hash([suma, total, cantidadViajes]);
}

CalificacionStruct createCalificacionStruct({
  int? suma,
  int? total,
  int? cantidadViajes,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    CalificacionStruct(
      suma: suma,
      total: total,
      cantidadViajes: cantidadViajes,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

CalificacionStruct? updateCalificacionStruct(
  CalificacionStruct? calificacion, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    calificacion
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addCalificacionStructData(
  Map<String, dynamic> firestoreData,
  CalificacionStruct? calificacion,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (calificacion == null) {
    return;
  }
  if (calificacion.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && calificacion.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final calificacionData =
      getCalificacionFirestoreData(calificacion, forFieldValue);
  final nestedData =
      calificacionData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = calificacion.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getCalificacionFirestoreData(
  CalificacionStruct? calificacion, [
  bool forFieldValue = false,
]) {
  if (calificacion == null) {
    return {};
  }
  final firestoreData = mapToFirestore(calificacion.toMap());

  // Add any Firestore field values
  mapToFirestore(calificacion.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getCalificacionListFirestoreData(
  List<CalificacionStruct>? calificacions,
) =>
    calificacions?.map((e) => getCalificacionFirestoreData(e, true)).toList() ??
    [];
