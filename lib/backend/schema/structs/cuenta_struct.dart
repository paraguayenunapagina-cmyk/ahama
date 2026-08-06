// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class CuentaStruct extends FFFirebaseStruct {
  CuentaStruct({
    String? titular,
    String? numeroCuenta,
    String? tipoCuenta,
    String? nombreBanco,
    String? idTitular,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _titular = titular,
        _numeroCuenta = numeroCuenta,
        _tipoCuenta = tipoCuenta,
        _nombreBanco = nombreBanco,
        _idTitular = idTitular,
        super(firestoreUtilData);

  // "titular" field.
  String? _titular;
  String get titular => _titular ?? '';
  set titular(String? val) => _titular = val;

  bool hasTitular() => _titular != null;

  // "numero_cuenta" field.
  String? _numeroCuenta;
  String get numeroCuenta => _numeroCuenta ?? '';
  set numeroCuenta(String? val) => _numeroCuenta = val;

  bool hasNumeroCuenta() => _numeroCuenta != null;

  // "tipo_cuenta" field.
  String? _tipoCuenta;
  String get tipoCuenta => _tipoCuenta ?? '';
  set tipoCuenta(String? val) => _tipoCuenta = val;

  bool hasTipoCuenta() => _tipoCuenta != null;

  // "nombre_banco" field.
  String? _nombreBanco;
  String get nombreBanco => _nombreBanco ?? '';
  set nombreBanco(String? val) => _nombreBanco = val;

  bool hasNombreBanco() => _nombreBanco != null;

  // "id_titular" field.
  String? _idTitular;
  String get idTitular => _idTitular ?? '';
  set idTitular(String? val) => _idTitular = val;

  bool hasIdTitular() => _idTitular != null;

  static CuentaStruct fromMap(Map<String, dynamic> data) => CuentaStruct(
        titular: data['titular'] as String?,
        numeroCuenta: data['numero_cuenta'] as String?,
        tipoCuenta: data['tipo_cuenta'] as String?,
        nombreBanco: data['nombre_banco'] as String?,
        idTitular: data['id_titular'] as String?,
      );

  static CuentaStruct? maybeFromMap(dynamic data) =>
      data is Map ? CuentaStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'titular': _titular,
        'numero_cuenta': _numeroCuenta,
        'tipo_cuenta': _tipoCuenta,
        'nombre_banco': _nombreBanco,
        'id_titular': _idTitular,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'titular': serializeParam(
          _titular,
          ParamType.String,
        ),
        'numero_cuenta': serializeParam(
          _numeroCuenta,
          ParamType.String,
        ),
        'tipo_cuenta': serializeParam(
          _tipoCuenta,
          ParamType.String,
        ),
        'nombre_banco': serializeParam(
          _nombreBanco,
          ParamType.String,
        ),
        'id_titular': serializeParam(
          _idTitular,
          ParamType.String,
        ),
      }.withoutNulls;

  static CuentaStruct fromSerializableMap(Map<String, dynamic> data) =>
      CuentaStruct(
        titular: deserializeParam(
          data['titular'],
          ParamType.String,
          false,
        ),
        numeroCuenta: deserializeParam(
          data['numero_cuenta'],
          ParamType.String,
          false,
        ),
        tipoCuenta: deserializeParam(
          data['tipo_cuenta'],
          ParamType.String,
          false,
        ),
        nombreBanco: deserializeParam(
          data['nombre_banco'],
          ParamType.String,
          false,
        ),
        idTitular: deserializeParam(
          data['id_titular'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'CuentaStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CuentaStruct &&
        titular == other.titular &&
        numeroCuenta == other.numeroCuenta &&
        tipoCuenta == other.tipoCuenta &&
        nombreBanco == other.nombreBanco &&
        idTitular == other.idTitular;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([titular, numeroCuenta, tipoCuenta, nombreBanco, idTitular]);
}

CuentaStruct createCuentaStruct({
  String? titular,
  String? numeroCuenta,
  String? tipoCuenta,
  String? nombreBanco,
  String? idTitular,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    CuentaStruct(
      titular: titular,
      numeroCuenta: numeroCuenta,
      tipoCuenta: tipoCuenta,
      nombreBanco: nombreBanco,
      idTitular: idTitular,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

CuentaStruct? updateCuentaStruct(
  CuentaStruct? cuenta, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    cuenta
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addCuentaStructData(
  Map<String, dynamic> firestoreData,
  CuentaStruct? cuenta,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (cuenta == null) {
    return;
  }
  if (cuenta.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && cuenta.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final cuentaData = getCuentaFirestoreData(cuenta, forFieldValue);
  final nestedData = cuentaData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = cuenta.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getCuentaFirestoreData(
  CuentaStruct? cuenta, [
  bool forFieldValue = false,
]) {
  if (cuenta == null) {
    return {};
  }
  final firestoreData = mapToFirestore(cuenta.toMap());

  // Add any Firestore field values
  mapToFirestore(cuenta.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getCuentaListFirestoreData(
  List<CuentaStruct>? cuentas,
) =>
    cuentas?.map((e) => getCuentaFirestoreData(e, true)).toList() ?? [];
