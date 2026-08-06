// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TarifasPaqueteriaStruct extends FFFirebaseStruct {
  TarifasPaqueteriaStruct({
    TarifaStruct? sobres,
    TarifaStruct? mediana,
    TarifaStruct? grande,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _sobres = sobres,
        _mediana = mediana,
        _grande = grande,
        super(firestoreUtilData);

  // "sobres" field.
  TarifaStruct? _sobres;
  TarifaStruct get sobres => _sobres ?? TarifaStruct();
  set sobres(TarifaStruct? val) => _sobres = val;

  void updateSobres(Function(TarifaStruct) updateFn) {
    updateFn(_sobres ??= TarifaStruct());
  }

  bool hasSobres() => _sobres != null;

  // "mediana" field.
  TarifaStruct? _mediana;
  TarifaStruct get mediana => _mediana ?? TarifaStruct();
  set mediana(TarifaStruct? val) => _mediana = val;

  void updateMediana(Function(TarifaStruct) updateFn) {
    updateFn(_mediana ??= TarifaStruct());
  }

  bool hasMediana() => _mediana != null;

  // "grande" field.
  TarifaStruct? _grande;
  TarifaStruct get grande => _grande ?? TarifaStruct();
  set grande(TarifaStruct? val) => _grande = val;

  void updateGrande(Function(TarifaStruct) updateFn) {
    updateFn(_grande ??= TarifaStruct());
  }

  bool hasGrande() => _grande != null;

  static TarifasPaqueteriaStruct fromMap(Map<String, dynamic> data) =>
      TarifasPaqueteriaStruct(
        sobres: data['sobres'] is TarifaStruct
            ? data['sobres']
            : TarifaStruct.maybeFromMap(data['sobres']),
        mediana: data['mediana'] is TarifaStruct
            ? data['mediana']
            : TarifaStruct.maybeFromMap(data['mediana']),
        grande: data['grande'] is TarifaStruct
            ? data['grande']
            : TarifaStruct.maybeFromMap(data['grande']),
      );

  static TarifasPaqueteriaStruct? maybeFromMap(dynamic data) => data is Map
      ? TarifasPaqueteriaStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'sobres': _sobres?.toMap(),
        'mediana': _mediana?.toMap(),
        'grande': _grande?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'sobres': serializeParam(
          _sobres,
          ParamType.DataStruct,
        ),
        'mediana': serializeParam(
          _mediana,
          ParamType.DataStruct,
        ),
        'grande': serializeParam(
          _grande,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static TarifasPaqueteriaStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      TarifasPaqueteriaStruct(
        sobres: deserializeStructParam(
          data['sobres'],
          ParamType.DataStruct,
          false,
          structBuilder: TarifaStruct.fromSerializableMap,
        ),
        mediana: deserializeStructParam(
          data['mediana'],
          ParamType.DataStruct,
          false,
          structBuilder: TarifaStruct.fromSerializableMap,
        ),
        grande: deserializeStructParam(
          data['grande'],
          ParamType.DataStruct,
          false,
          structBuilder: TarifaStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'TarifasPaqueteriaStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TarifasPaqueteriaStruct &&
        sobres == other.sobres &&
        mediana == other.mediana &&
        grande == other.grande;
  }

  @override
  int get hashCode => const ListEquality().hash([sobres, mediana, grande]);
}

TarifasPaqueteriaStruct createTarifasPaqueteriaStruct({
  TarifaStruct? sobres,
  TarifaStruct? mediana,
  TarifaStruct? grande,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    TarifasPaqueteriaStruct(
      sobres: sobres ?? (clearUnsetFields ? TarifaStruct() : null),
      mediana: mediana ?? (clearUnsetFields ? TarifaStruct() : null),
      grande: grande ?? (clearUnsetFields ? TarifaStruct() : null),
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

TarifasPaqueteriaStruct? updateTarifasPaqueteriaStruct(
  TarifasPaqueteriaStruct? tarifasPaqueteria, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    tarifasPaqueteria
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addTarifasPaqueteriaStructData(
  Map<String, dynamic> firestoreData,
  TarifasPaqueteriaStruct? tarifasPaqueteria,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (tarifasPaqueteria == null) {
    return;
  }
  if (tarifasPaqueteria.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && tarifasPaqueteria.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final tarifasPaqueteriaData =
      getTarifasPaqueteriaFirestoreData(tarifasPaqueteria, forFieldValue);
  final nestedData =
      tarifasPaqueteriaData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = tarifasPaqueteria.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getTarifasPaqueteriaFirestoreData(
  TarifasPaqueteriaStruct? tarifasPaqueteria, [
  bool forFieldValue = false,
]) {
  if (tarifasPaqueteria == null) {
    return {};
  }
  final firestoreData = mapToFirestore(tarifasPaqueteria.toMap());

  // Handle nested data for "sobres" field.
  addTarifaStructData(
    firestoreData,
    tarifasPaqueteria.hasSobres() ? tarifasPaqueteria.sobres : null,
    'sobres',
    forFieldValue,
  );

  // Handle nested data for "mediana" field.
  addTarifaStructData(
    firestoreData,
    tarifasPaqueteria.hasMediana() ? tarifasPaqueteria.mediana : null,
    'mediana',
    forFieldValue,
  );

  // Handle nested data for "grande" field.
  addTarifaStructData(
    firestoreData,
    tarifasPaqueteria.hasGrande() ? tarifasPaqueteria.grande : null,
    'grande',
    forFieldValue,
  );

  // Add any Firestore field values
  mapToFirestore(tarifasPaqueteria.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getTarifasPaqueteriaListFirestoreData(
  List<TarifasPaqueteriaStruct>? tarifasPaqueterias,
) =>
    tarifasPaqueterias
        ?.map((e) => getTarifasPaqueteriaFirestoreData(e, true))
        .toList() ??
    [];
