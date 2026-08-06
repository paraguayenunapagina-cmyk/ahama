// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ContactosEmergenciaStruct extends FFFirebaseStruct {
  ContactosEmergenciaStruct({
    String? nombre,
    TelefonoStruct? telefono,
    DateTime? fecha,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _nombre = nombre,
        _telefono = telefono,
        _fecha = fecha,
        super(firestoreUtilData);

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  set nombre(String? val) => _nombre = val;

  bool hasNombre() => _nombre != null;

  // "telefono" field.
  TelefonoStruct? _telefono;
  TelefonoStruct get telefono => _telefono ?? TelefonoStruct();
  set telefono(TelefonoStruct? val) => _telefono = val;

  void updateTelefono(Function(TelefonoStruct) updateFn) {
    updateFn(_telefono ??= TelefonoStruct());
  }

  bool hasTelefono() => _telefono != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  set fecha(DateTime? val) => _fecha = val;

  bool hasFecha() => _fecha != null;

  static ContactosEmergenciaStruct fromMap(Map<String, dynamic> data) =>
      ContactosEmergenciaStruct(
        nombre: data['nombre'] as String?,
        telefono: data['telefono'] is TelefonoStruct
            ? data['telefono']
            : TelefonoStruct.maybeFromMap(data['telefono']),
        fecha: data['fecha'] as DateTime?,
      );

  static ContactosEmergenciaStruct? maybeFromMap(dynamic data) => data is Map
      ? ContactosEmergenciaStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'nombre': _nombre,
        'telefono': _telefono?.toMap(),
        'fecha': _fecha,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'nombre': serializeParam(
          _nombre,
          ParamType.String,
        ),
        'telefono': serializeParam(
          _telefono,
          ParamType.DataStruct,
        ),
        'fecha': serializeParam(
          _fecha,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static ContactosEmergenciaStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      ContactosEmergenciaStruct(
        nombre: deserializeParam(
          data['nombre'],
          ParamType.String,
          false,
        ),
        telefono: deserializeStructParam(
          data['telefono'],
          ParamType.DataStruct,
          false,
          structBuilder: TelefonoStruct.fromSerializableMap,
        ),
        fecha: deserializeParam(
          data['fecha'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'ContactosEmergenciaStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ContactosEmergenciaStruct &&
        nombre == other.nombre &&
        telefono == other.telefono &&
        fecha == other.fecha;
  }

  @override
  int get hashCode => const ListEquality().hash([nombre, telefono, fecha]);
}

ContactosEmergenciaStruct createContactosEmergenciaStruct({
  String? nombre,
  TelefonoStruct? telefono,
  DateTime? fecha,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ContactosEmergenciaStruct(
      nombre: nombre,
      telefono: telefono ?? (clearUnsetFields ? TelefonoStruct() : null),
      fecha: fecha,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ContactosEmergenciaStruct? updateContactosEmergenciaStruct(
  ContactosEmergenciaStruct? contactosEmergencia, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    contactosEmergencia
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addContactosEmergenciaStructData(
  Map<String, dynamic> firestoreData,
  ContactosEmergenciaStruct? contactosEmergencia,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (contactosEmergencia == null) {
    return;
  }
  if (contactosEmergencia.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && contactosEmergencia.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final contactosEmergenciaData =
      getContactosEmergenciaFirestoreData(contactosEmergencia, forFieldValue);
  final nestedData =
      contactosEmergenciaData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      contactosEmergencia.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getContactosEmergenciaFirestoreData(
  ContactosEmergenciaStruct? contactosEmergencia, [
  bool forFieldValue = false,
]) {
  if (contactosEmergencia == null) {
    return {};
  }
  final firestoreData = mapToFirestore(contactosEmergencia.toMap());

  // Handle nested data for "telefono" field.
  addTelefonoStructData(
    firestoreData,
    contactosEmergencia.hasTelefono() ? contactosEmergencia.telefono : null,
    'telefono',
    forFieldValue,
  );

  // Add any Firestore field values
  mapToFirestore(contactosEmergencia.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getContactosEmergenciaListFirestoreData(
  List<ContactosEmergenciaStruct>? contactosEmergencias,
) =>
    contactosEmergencias
        ?.map((e) => getContactosEmergenciaFirestoreData(e, true))
        .toList() ??
    [];
