// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class MetodosStruct extends FFFirebaseStruct {
  MetodosStruct({
    String? nombre,
    String? src,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _nombre = nombre,
        _src = src,
        super(firestoreUtilData);

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  set nombre(String? val) => _nombre = val;

  bool hasNombre() => _nombre != null;

  // "src" field.
  String? _src;
  String get src => _src ?? '';
  set src(String? val) => _src = val;

  bool hasSrc() => _src != null;

  static MetodosStruct fromMap(Map<String, dynamic> data) => MetodosStruct(
        nombre: data['nombre'] as String?,
        src: data['src'] as String?,
      );

  static MetodosStruct? maybeFromMap(dynamic data) =>
      data is Map ? MetodosStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'nombre': _nombre,
        'src': _src,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'nombre': serializeParam(
          _nombre,
          ParamType.String,
        ),
        'src': serializeParam(
          _src,
          ParamType.String,
        ),
      }.withoutNulls;

  static MetodosStruct fromSerializableMap(Map<String, dynamic> data) =>
      MetodosStruct(
        nombre: deserializeParam(
          data['nombre'],
          ParamType.String,
          false,
        ),
        src: deserializeParam(
          data['src'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'MetodosStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is MetodosStruct && nombre == other.nombre && src == other.src;
  }

  @override
  int get hashCode => const ListEquality().hash([nombre, src]);
}

MetodosStruct createMetodosStruct({
  String? nombre,
  String? src,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    MetodosStruct(
      nombre: nombre,
      src: src,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

MetodosStruct? updateMetodosStruct(
  MetodosStruct? metodos, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    metodos
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addMetodosStructData(
  Map<String, dynamic> firestoreData,
  MetodosStruct? metodos,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (metodos == null) {
    return;
  }
  if (metodos.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && metodos.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final metodosData = getMetodosFirestoreData(metodos, forFieldValue);
  final nestedData = metodosData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = metodos.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getMetodosFirestoreData(
  MetodosStruct? metodos, [
  bool forFieldValue = false,
]) {
  if (metodos == null) {
    return {};
  }
  final firestoreData = mapToFirestore(metodos.toMap());

  // Add any Firestore field values
  mapToFirestore(metodos.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getMetodosListFirestoreData(
  List<MetodosStruct>? metodoss,
) =>
    metodoss?.map((e) => getMetodosFirestoreData(e, true)).toList() ?? [];
