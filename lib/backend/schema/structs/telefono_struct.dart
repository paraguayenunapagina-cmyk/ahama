// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class TelefonoStruct extends FFFirebaseStruct {
  TelefonoStruct({
    String? bandera,
    String? lada,
    String? pais,
    bool? verificado,
    String? telefonoSinLada,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _bandera = bandera,
        _lada = lada,
        _pais = pais,
        _verificado = verificado,
        _telefonoSinLada = telefonoSinLada,
        super(firestoreUtilData);

  // "bandera" field.
  String? _bandera;
  String get bandera => _bandera ?? '';
  set bandera(String? val) => _bandera = val;

  bool hasBandera() => _bandera != null;

  // "lada" field.
  String? _lada;
  String get lada => _lada ?? '';
  set lada(String? val) => _lada = val;

  bool hasLada() => _lada != null;

  // "pais" field.
  String? _pais;
  String get pais => _pais ?? '';
  set pais(String? val) => _pais = val;

  bool hasPais() => _pais != null;

  // "verificado" field.
  bool? _verificado;
  bool get verificado => _verificado ?? false;
  set verificado(bool? val) => _verificado = val;

  bool hasVerificado() => _verificado != null;

  // "telefono_sin_lada" field.
  String? _telefonoSinLada;
  String get telefonoSinLada => _telefonoSinLada ?? '';
  set telefonoSinLada(String? val) => _telefonoSinLada = val;

  bool hasTelefonoSinLada() => _telefonoSinLada != null;

  static TelefonoStruct fromMap(Map<String, dynamic> data) => TelefonoStruct(
        bandera: data['bandera'] as String?,
        lada: data['lada'] as String?,
        pais: data['pais'] as String?,
        verificado: data['verificado'] as bool?,
        telefonoSinLada: data['telefono_sin_lada'] as String?,
      );

  static TelefonoStruct? maybeFromMap(dynamic data) =>
      data is Map ? TelefonoStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'bandera': _bandera,
        'lada': _lada,
        'pais': _pais,
        'verificado': _verificado,
        'telefono_sin_lada': _telefonoSinLada,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'bandera': serializeParam(
          _bandera,
          ParamType.String,
        ),
        'lada': serializeParam(
          _lada,
          ParamType.String,
        ),
        'pais': serializeParam(
          _pais,
          ParamType.String,
        ),
        'verificado': serializeParam(
          _verificado,
          ParamType.bool,
        ),
        'telefono_sin_lada': serializeParam(
          _telefonoSinLada,
          ParamType.String,
        ),
      }.withoutNulls;

  static TelefonoStruct fromSerializableMap(Map<String, dynamic> data) =>
      TelefonoStruct(
        bandera: deserializeParam(
          data['bandera'],
          ParamType.String,
          false,
        ),
        lada: deserializeParam(
          data['lada'],
          ParamType.String,
          false,
        ),
        pais: deserializeParam(
          data['pais'],
          ParamType.String,
          false,
        ),
        verificado: deserializeParam(
          data['verificado'],
          ParamType.bool,
          false,
        ),
        telefonoSinLada: deserializeParam(
          data['telefono_sin_lada'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'TelefonoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TelefonoStruct &&
        bandera == other.bandera &&
        lada == other.lada &&
        pais == other.pais &&
        verificado == other.verificado &&
        telefonoSinLada == other.telefonoSinLada;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([bandera, lada, pais, verificado, telefonoSinLada]);
}

TelefonoStruct createTelefonoStruct({
  String? bandera,
  String? lada,
  String? pais,
  bool? verificado,
  String? telefonoSinLada,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    TelefonoStruct(
      bandera: bandera,
      lada: lada,
      pais: pais,
      verificado: verificado,
      telefonoSinLada: telefonoSinLada,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

TelefonoStruct? updateTelefonoStruct(
  TelefonoStruct? telefono, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    telefono
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addTelefonoStructData(
  Map<String, dynamic> firestoreData,
  TelefonoStruct? telefono,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (telefono == null) {
    return;
  }
  if (telefono.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && telefono.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final telefonoData = getTelefonoFirestoreData(telefono, forFieldValue);
  final nestedData = telefonoData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = telefono.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getTelefonoFirestoreData(
  TelefonoStruct? telefono, [
  bool forFieldValue = false,
]) {
  if (telefono == null) {
    return {};
  }
  final firestoreData = mapToFirestore(telefono.toMap());

  // Add any Firestore field values
  mapToFirestore(telefono.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getTelefonoListFirestoreData(
  List<TelefonoStruct>? telefonos,
) =>
    telefonos?.map((e) => getTelefonoFirestoreData(e, true)).toList() ?? [];
