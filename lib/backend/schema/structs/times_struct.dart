// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class TimesStruct extends FFFirebaseStruct {
  TimesStruct({
    DateTime? fechaBuscandoConductor,
    DateTime? fechaAceptado,
    DateTime? fechaLlegoConductor,
    DateTime? fechaEnCamino,
    DateTime? fechaConcluido,
    DateTime? fechaCancelado,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _fechaBuscandoConductor = fechaBuscandoConductor,
        _fechaAceptado = fechaAceptado,
        _fechaLlegoConductor = fechaLlegoConductor,
        _fechaEnCamino = fechaEnCamino,
        _fechaConcluido = fechaConcluido,
        _fechaCancelado = fechaCancelado,
        super(firestoreUtilData);

  // "fecha_buscando_conductor" field.
  DateTime? _fechaBuscandoConductor;
  DateTime? get fechaBuscandoConductor => _fechaBuscandoConductor;
  set fechaBuscandoConductor(DateTime? val) => _fechaBuscandoConductor = val;

  bool hasFechaBuscandoConductor() => _fechaBuscandoConductor != null;

  // "fecha_aceptado" field.
  DateTime? _fechaAceptado;
  DateTime? get fechaAceptado => _fechaAceptado;
  set fechaAceptado(DateTime? val) => _fechaAceptado = val;

  bool hasFechaAceptado() => _fechaAceptado != null;

  // "fecha_llego_conductor" field.
  DateTime? _fechaLlegoConductor;
  DateTime? get fechaLlegoConductor => _fechaLlegoConductor;
  set fechaLlegoConductor(DateTime? val) => _fechaLlegoConductor = val;

  bool hasFechaLlegoConductor() => _fechaLlegoConductor != null;

  // "fecha_en_camino" field.
  DateTime? _fechaEnCamino;
  DateTime? get fechaEnCamino => _fechaEnCamino;
  set fechaEnCamino(DateTime? val) => _fechaEnCamino = val;

  bool hasFechaEnCamino() => _fechaEnCamino != null;

  // "fecha_concluido" field.
  DateTime? _fechaConcluido;
  DateTime? get fechaConcluido => _fechaConcluido;
  set fechaConcluido(DateTime? val) => _fechaConcluido = val;

  bool hasFechaConcluido() => _fechaConcluido != null;

  // "fecha_cancelado" field.
  DateTime? _fechaCancelado;
  DateTime? get fechaCancelado => _fechaCancelado;
  set fechaCancelado(DateTime? val) => _fechaCancelado = val;

  bool hasFechaCancelado() => _fechaCancelado != null;

  static TimesStruct fromMap(Map<String, dynamic> data) => TimesStruct(
        fechaBuscandoConductor: data['fecha_buscando_conductor'] as DateTime?,
        fechaAceptado: data['fecha_aceptado'] as DateTime?,
        fechaLlegoConductor: data['fecha_llego_conductor'] as DateTime?,
        fechaEnCamino: data['fecha_en_camino'] as DateTime?,
        fechaConcluido: data['fecha_concluido'] as DateTime?,
        fechaCancelado: data['fecha_cancelado'] as DateTime?,
      );

  static TimesStruct? maybeFromMap(dynamic data) =>
      data is Map ? TimesStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'fecha_buscando_conductor': _fechaBuscandoConductor,
        'fecha_aceptado': _fechaAceptado,
        'fecha_llego_conductor': _fechaLlegoConductor,
        'fecha_en_camino': _fechaEnCamino,
        'fecha_concluido': _fechaConcluido,
        'fecha_cancelado': _fechaCancelado,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'fecha_buscando_conductor': serializeParam(
          _fechaBuscandoConductor,
          ParamType.DateTime,
        ),
        'fecha_aceptado': serializeParam(
          _fechaAceptado,
          ParamType.DateTime,
        ),
        'fecha_llego_conductor': serializeParam(
          _fechaLlegoConductor,
          ParamType.DateTime,
        ),
        'fecha_en_camino': serializeParam(
          _fechaEnCamino,
          ParamType.DateTime,
        ),
        'fecha_concluido': serializeParam(
          _fechaConcluido,
          ParamType.DateTime,
        ),
        'fecha_cancelado': serializeParam(
          _fechaCancelado,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static TimesStruct fromSerializableMap(Map<String, dynamic> data) =>
      TimesStruct(
        fechaBuscandoConductor: deserializeParam(
          data['fecha_buscando_conductor'],
          ParamType.DateTime,
          false,
        ),
        fechaAceptado: deserializeParam(
          data['fecha_aceptado'],
          ParamType.DateTime,
          false,
        ),
        fechaLlegoConductor: deserializeParam(
          data['fecha_llego_conductor'],
          ParamType.DateTime,
          false,
        ),
        fechaEnCamino: deserializeParam(
          data['fecha_en_camino'],
          ParamType.DateTime,
          false,
        ),
        fechaConcluido: deserializeParam(
          data['fecha_concluido'],
          ParamType.DateTime,
          false,
        ),
        fechaCancelado: deserializeParam(
          data['fecha_cancelado'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'TimesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TimesStruct &&
        fechaBuscandoConductor == other.fechaBuscandoConductor &&
        fechaAceptado == other.fechaAceptado &&
        fechaLlegoConductor == other.fechaLlegoConductor &&
        fechaEnCamino == other.fechaEnCamino &&
        fechaConcluido == other.fechaConcluido &&
        fechaCancelado == other.fechaCancelado;
  }

  @override
  int get hashCode => const ListEquality().hash([
        fechaBuscandoConductor,
        fechaAceptado,
        fechaLlegoConductor,
        fechaEnCamino,
        fechaConcluido,
        fechaCancelado
      ]);
}

TimesStruct createTimesStruct({
  DateTime? fechaBuscandoConductor,
  DateTime? fechaAceptado,
  DateTime? fechaLlegoConductor,
  DateTime? fechaEnCamino,
  DateTime? fechaConcluido,
  DateTime? fechaCancelado,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    TimesStruct(
      fechaBuscandoConductor: fechaBuscandoConductor,
      fechaAceptado: fechaAceptado,
      fechaLlegoConductor: fechaLlegoConductor,
      fechaEnCamino: fechaEnCamino,
      fechaConcluido: fechaConcluido,
      fechaCancelado: fechaCancelado,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

TimesStruct? updateTimesStruct(
  TimesStruct? times, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    times
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addTimesStructData(
  Map<String, dynamic> firestoreData,
  TimesStruct? times,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (times == null) {
    return;
  }
  if (times.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && times.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final timesData = getTimesFirestoreData(times, forFieldValue);
  final nestedData = timesData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = times.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getTimesFirestoreData(
  TimesStruct? times, [
  bool forFieldValue = false,
]) {
  if (times == null) {
    return {};
  }
  final firestoreData = mapToFirestore(times.toMap());

  // Add any Firestore field values
  mapToFirestore(times.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getTimesListFirestoreData(
  List<TimesStruct>? timess,
) =>
    timess?.map((e) => getTimesFirestoreData(e, true)).toList() ?? [];
