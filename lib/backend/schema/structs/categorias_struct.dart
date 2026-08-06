// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class CategoriasStruct extends FFFirebaseStruct {
  CategoriasStruct({
    String? src,
    String? nombre,
    String? nombreIngles,
    String? id,
    bool? estado,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _src = src,
        _nombre = nombre,
        _nombreIngles = nombreIngles,
        _id = id,
        _estado = estado,
        super(firestoreUtilData);

  // "src" field.
  String? _src;
  String get src => _src ?? '';
  set src(String? val) => _src = val;

  bool hasSrc() => _src != null;

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  set nombre(String? val) => _nombre = val;

  bool hasNombre() => _nombre != null;

  // "nombre_ingles" field.
  String? _nombreIngles;
  String get nombreIngles => _nombreIngles ?? '';
  set nombreIngles(String? val) => _nombreIngles = val;

  bool hasNombreIngles() => _nombreIngles != null;

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  // "estado" field.
  bool? _estado;
  bool get estado => _estado ?? false;
  set estado(bool? val) => _estado = val;

  bool hasEstado() => _estado != null;

  static CategoriasStruct fromMap(Map<String, dynamic> data) =>
      CategoriasStruct(
        src: data['src'] as String?,
        nombre: data['nombre'] as String?,
        nombreIngles: data['nombre_ingles'] as String?,
        id: data['id'] as String?,
        estado: data['estado'] as bool?,
      );

  static CategoriasStruct? maybeFromMap(dynamic data) => data is Map
      ? CategoriasStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'src': _src,
        'nombre': _nombre,
        'nombre_ingles': _nombreIngles,
        'id': _id,
        'estado': _estado,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'src': serializeParam(
          _src,
          ParamType.String,
        ),
        'nombre': serializeParam(
          _nombre,
          ParamType.String,
        ),
        'nombre_ingles': serializeParam(
          _nombreIngles,
          ParamType.String,
        ),
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
        'estado': serializeParam(
          _estado,
          ParamType.bool,
        ),
      }.withoutNulls;

  static CategoriasStruct fromSerializableMap(Map<String, dynamic> data) =>
      CategoriasStruct(
        src: deserializeParam(
          data['src'],
          ParamType.String,
          false,
        ),
        nombre: deserializeParam(
          data['nombre'],
          ParamType.String,
          false,
        ),
        nombreIngles: deserializeParam(
          data['nombre_ingles'],
          ParamType.String,
          false,
        ),
        id: deserializeParam(
          data['id'],
          ParamType.String,
          false,
        ),
        estado: deserializeParam(
          data['estado'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'CategoriasStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CategoriasStruct &&
        src == other.src &&
        nombre == other.nombre &&
        nombreIngles == other.nombreIngles &&
        id == other.id &&
        estado == other.estado;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([src, nombre, nombreIngles, id, estado]);
}

CategoriasStruct createCategoriasStruct({
  String? src,
  String? nombre,
  String? nombreIngles,
  String? id,
  bool? estado,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    CategoriasStruct(
      src: src,
      nombre: nombre,
      nombreIngles: nombreIngles,
      id: id,
      estado: estado,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

CategoriasStruct? updateCategoriasStruct(
  CategoriasStruct? categorias, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    categorias
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addCategoriasStructData(
  Map<String, dynamic> firestoreData,
  CategoriasStruct? categorias,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (categorias == null) {
    return;
  }
  if (categorias.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && categorias.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final categoriasData = getCategoriasFirestoreData(categorias, forFieldValue);
  final nestedData = categoriasData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = categorias.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getCategoriasFirestoreData(
  CategoriasStruct? categorias, [
  bool forFieldValue = false,
]) {
  if (categorias == null) {
    return {};
  }
  final firestoreData = mapToFirestore(categorias.toMap());

  // Add any Firestore field values
  mapToFirestore(categorias.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getCategoriasListFirestoreData(
  List<CategoriasStruct>? categoriass,
) =>
    categoriass?.map((e) => getCategoriasFirestoreData(e, true)).toList() ?? [];
