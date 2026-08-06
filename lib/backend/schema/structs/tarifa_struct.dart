// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class TarifaStruct extends FFFirebaseStruct {
  TarifaStruct({
    String? categoriaId,
    double? costoPorKm,
    double? tarifaMinima,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _categoriaId = categoriaId,
        _costoPorKm = costoPorKm,
        _tarifaMinima = tarifaMinima,
        super(firestoreUtilData);

  // "categoriaId" field.
  String? _categoriaId;
  String get categoriaId => _categoriaId ?? '';
  set categoriaId(String? val) => _categoriaId = val;

  bool hasCategoriaId() => _categoriaId != null;

  // "costoPorKm" field.
  double? _costoPorKm;
  double get costoPorKm => _costoPorKm ?? 0.0;
  set costoPorKm(double? val) => _costoPorKm = val;

  void incrementCostoPorKm(double amount) => costoPorKm = costoPorKm + amount;

  bool hasCostoPorKm() => _costoPorKm != null;

  // "tarifaMinima" field.
  double? _tarifaMinima;
  double get tarifaMinima => _tarifaMinima ?? 0.0;
  set tarifaMinima(double? val) => _tarifaMinima = val;

  void incrementTarifaMinima(double amount) =>
      tarifaMinima = tarifaMinima + amount;

  bool hasTarifaMinima() => _tarifaMinima != null;

  static TarifaStruct fromMap(Map<String, dynamic> data) => TarifaStruct(
        categoriaId: data['categoriaId'] as String?,
        costoPorKm: castToType<double>(data['costoPorKm']),
        tarifaMinima: castToType<double>(data['tarifaMinima']),
      );

  static TarifaStruct? maybeFromMap(dynamic data) =>
      data is Map ? TarifaStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'categoriaId': _categoriaId,
        'costoPorKm': _costoPorKm,
        'tarifaMinima': _tarifaMinima,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'categoriaId': serializeParam(
          _categoriaId,
          ParamType.String,
        ),
        'costoPorKm': serializeParam(
          _costoPorKm,
          ParamType.double,
        ),
        'tarifaMinima': serializeParam(
          _tarifaMinima,
          ParamType.double,
        ),
      }.withoutNulls;

  static TarifaStruct fromSerializableMap(Map<String, dynamic> data) =>
      TarifaStruct(
        categoriaId: deserializeParam(
          data['categoriaId'],
          ParamType.String,
          false,
        ),
        costoPorKm: deserializeParam(
          data['costoPorKm'],
          ParamType.double,
          false,
        ),
        tarifaMinima: deserializeParam(
          data['tarifaMinima'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'TarifaStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TarifaStruct &&
        categoriaId == other.categoriaId &&
        costoPorKm == other.costoPorKm &&
        tarifaMinima == other.tarifaMinima;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([categoriaId, costoPorKm, tarifaMinima]);
}

TarifaStruct createTarifaStruct({
  String? categoriaId,
  double? costoPorKm,
  double? tarifaMinima,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    TarifaStruct(
      categoriaId: categoriaId,
      costoPorKm: costoPorKm,
      tarifaMinima: tarifaMinima,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

TarifaStruct? updateTarifaStruct(
  TarifaStruct? tarifa, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    tarifa
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addTarifaStructData(
  Map<String, dynamic> firestoreData,
  TarifaStruct? tarifa,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (tarifa == null) {
    return;
  }
  if (tarifa.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && tarifa.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final tarifaData = getTarifaFirestoreData(tarifa, forFieldValue);
  final nestedData = tarifaData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = tarifa.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getTarifaFirestoreData(
  TarifaStruct? tarifa, [
  bool forFieldValue = false,
]) {
  if (tarifa == null) {
    return {};
  }
  final firestoreData = mapToFirestore(tarifa.toMap());

  // Add any Firestore field values
  mapToFirestore(tarifa.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getTarifaListFirestoreData(
  List<TarifaStruct>? tarifas,
) =>
    tarifas?.map((e) => getTarifaFirestoreData(e, true)).toList() ?? [];
