// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class CalificacionesStruct extends FFFirebaseStruct {
  CalificacionesStruct({
    int? ratingPasajero,
    String? comentarioPasajero,
    int? ratingConductor,
    String? comentarioConductor,
    DocumentReference? idconductor,
    DocumentReference? idpasajero,
    DocumentReference? idservicio,
    DateTime? fecha,
    String? nombreConductor,
    String? nombrePasajero,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _ratingPasajero = ratingPasajero,
        _comentarioPasajero = comentarioPasajero,
        _ratingConductor = ratingConductor,
        _comentarioConductor = comentarioConductor,
        _idconductor = idconductor,
        _idpasajero = idpasajero,
        _idservicio = idservicio,
        _fecha = fecha,
        _nombreConductor = nombreConductor,
        _nombrePasajero = nombrePasajero,
        super(firestoreUtilData);

  // "ratingPasajero" field.
  int? _ratingPasajero;
  int get ratingPasajero => _ratingPasajero ?? 0;
  set ratingPasajero(int? val) => _ratingPasajero = val;

  void incrementRatingPasajero(int amount) =>
      ratingPasajero = ratingPasajero + amount;

  bool hasRatingPasajero() => _ratingPasajero != null;

  // "comentarioPasajero" field.
  String? _comentarioPasajero;
  String get comentarioPasajero => _comentarioPasajero ?? '';
  set comentarioPasajero(String? val) => _comentarioPasajero = val;

  bool hasComentarioPasajero() => _comentarioPasajero != null;

  // "ratingConductor" field.
  int? _ratingConductor;
  int get ratingConductor => _ratingConductor ?? 0;
  set ratingConductor(int? val) => _ratingConductor = val;

  void incrementRatingConductor(int amount) =>
      ratingConductor = ratingConductor + amount;

  bool hasRatingConductor() => _ratingConductor != null;

  // "comentarioConductor" field.
  String? _comentarioConductor;
  String get comentarioConductor => _comentarioConductor ?? '';
  set comentarioConductor(String? val) => _comentarioConductor = val;

  bool hasComentarioConductor() => _comentarioConductor != null;

  // "idconductor" field.
  DocumentReference? _idconductor;
  DocumentReference? get idconductor => _idconductor;
  set idconductor(DocumentReference? val) => _idconductor = val;

  bool hasIdconductor() => _idconductor != null;

  // "idpasajero" field.
  DocumentReference? _idpasajero;
  DocumentReference? get idpasajero => _idpasajero;
  set idpasajero(DocumentReference? val) => _idpasajero = val;

  bool hasIdpasajero() => _idpasajero != null;

  // "idservicio" field.
  DocumentReference? _idservicio;
  DocumentReference? get idservicio => _idservicio;
  set idservicio(DocumentReference? val) => _idservicio = val;

  bool hasIdservicio() => _idservicio != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  set fecha(DateTime? val) => _fecha = val;

  bool hasFecha() => _fecha != null;

  // "nombreConductor" field.
  String? _nombreConductor;
  String get nombreConductor => _nombreConductor ?? '';
  set nombreConductor(String? val) => _nombreConductor = val;

  bool hasNombreConductor() => _nombreConductor != null;

  // "nombrePasajero" field.
  String? _nombrePasajero;
  String get nombrePasajero => _nombrePasajero ?? '';
  set nombrePasajero(String? val) => _nombrePasajero = val;

  bool hasNombrePasajero() => _nombrePasajero != null;

  static CalificacionesStruct fromMap(Map<String, dynamic> data) =>
      CalificacionesStruct(
        ratingPasajero: castToType<int>(data['ratingPasajero']),
        comentarioPasajero: data['comentarioPasajero'] as String?,
        ratingConductor: castToType<int>(data['ratingConductor']),
        comentarioConductor: data['comentarioConductor'] as String?,
        idconductor: data['idconductor'] as DocumentReference?,
        idpasajero: data['idpasajero'] as DocumentReference?,
        idservicio: data['idservicio'] as DocumentReference?,
        fecha: data['fecha'] as DateTime?,
        nombreConductor: data['nombreConductor'] as String?,
        nombrePasajero: data['nombrePasajero'] as String?,
      );

  static CalificacionesStruct? maybeFromMap(dynamic data) => data is Map
      ? CalificacionesStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'ratingPasajero': _ratingPasajero,
        'comentarioPasajero': _comentarioPasajero,
        'ratingConductor': _ratingConductor,
        'comentarioConductor': _comentarioConductor,
        'idconductor': _idconductor,
        'idpasajero': _idpasajero,
        'idservicio': _idservicio,
        'fecha': _fecha,
        'nombreConductor': _nombreConductor,
        'nombrePasajero': _nombrePasajero,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'ratingPasajero': serializeParam(
          _ratingPasajero,
          ParamType.int,
        ),
        'comentarioPasajero': serializeParam(
          _comentarioPasajero,
          ParamType.String,
        ),
        'ratingConductor': serializeParam(
          _ratingConductor,
          ParamType.int,
        ),
        'comentarioConductor': serializeParam(
          _comentarioConductor,
          ParamType.String,
        ),
        'idconductor': serializeParam(
          _idconductor,
          ParamType.DocumentReference,
        ),
        'idpasajero': serializeParam(
          _idpasajero,
          ParamType.DocumentReference,
        ),
        'idservicio': serializeParam(
          _idservicio,
          ParamType.DocumentReference,
        ),
        'fecha': serializeParam(
          _fecha,
          ParamType.DateTime,
        ),
        'nombreConductor': serializeParam(
          _nombreConductor,
          ParamType.String,
        ),
        'nombrePasajero': serializeParam(
          _nombrePasajero,
          ParamType.String,
        ),
      }.withoutNulls;

  static CalificacionesStruct fromSerializableMap(Map<String, dynamic> data) =>
      CalificacionesStruct(
        ratingPasajero: deserializeParam(
          data['ratingPasajero'],
          ParamType.int,
          false,
        ),
        comentarioPasajero: deserializeParam(
          data['comentarioPasajero'],
          ParamType.String,
          false,
        ),
        ratingConductor: deserializeParam(
          data['ratingConductor'],
          ParamType.int,
          false,
        ),
        comentarioConductor: deserializeParam(
          data['comentarioConductor'],
          ParamType.String,
          false,
        ),
        idconductor: deserializeParam(
          data['idconductor'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['users'],
        ),
        idpasajero: deserializeParam(
          data['idpasajero'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['users'],
        ),
        idservicio: deserializeParam(
          data['idservicio'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['servicios_historial'],
        ),
        fecha: deserializeParam(
          data['fecha'],
          ParamType.DateTime,
          false,
        ),
        nombreConductor: deserializeParam(
          data['nombreConductor'],
          ParamType.String,
          false,
        ),
        nombrePasajero: deserializeParam(
          data['nombrePasajero'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'CalificacionesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CalificacionesStruct &&
        ratingPasajero == other.ratingPasajero &&
        comentarioPasajero == other.comentarioPasajero &&
        ratingConductor == other.ratingConductor &&
        comentarioConductor == other.comentarioConductor &&
        idconductor == other.idconductor &&
        idpasajero == other.idpasajero &&
        idservicio == other.idservicio &&
        fecha == other.fecha &&
        nombreConductor == other.nombreConductor &&
        nombrePasajero == other.nombrePasajero;
  }

  @override
  int get hashCode => const ListEquality().hash([
        ratingPasajero,
        comentarioPasajero,
        ratingConductor,
        comentarioConductor,
        idconductor,
        idpasajero,
        idservicio,
        fecha,
        nombreConductor,
        nombrePasajero
      ]);
}

CalificacionesStruct createCalificacionesStruct({
  int? ratingPasajero,
  String? comentarioPasajero,
  int? ratingConductor,
  String? comentarioConductor,
  DocumentReference? idconductor,
  DocumentReference? idpasajero,
  DocumentReference? idservicio,
  DateTime? fecha,
  String? nombreConductor,
  String? nombrePasajero,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    CalificacionesStruct(
      ratingPasajero: ratingPasajero,
      comentarioPasajero: comentarioPasajero,
      ratingConductor: ratingConductor,
      comentarioConductor: comentarioConductor,
      idconductor: idconductor,
      idpasajero: idpasajero,
      idservicio: idservicio,
      fecha: fecha,
      nombreConductor: nombreConductor,
      nombrePasajero: nombrePasajero,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

CalificacionesStruct? updateCalificacionesStruct(
  CalificacionesStruct? calificaciones, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    calificaciones
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addCalificacionesStructData(
  Map<String, dynamic> firestoreData,
  CalificacionesStruct? calificaciones,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (calificaciones == null) {
    return;
  }
  if (calificaciones.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && calificaciones.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final calificacionesData =
      getCalificacionesFirestoreData(calificaciones, forFieldValue);
  final nestedData =
      calificacionesData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = calificaciones.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getCalificacionesFirestoreData(
  CalificacionesStruct? calificaciones, [
  bool forFieldValue = false,
]) {
  if (calificaciones == null) {
    return {};
  }
  final firestoreData = mapToFirestore(calificaciones.toMap());

  // Add any Firestore field values
  mapToFirestore(calificaciones.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getCalificacionesListFirestoreData(
  List<CalificacionesStruct>? calificacioness,
) =>
    calificacioness
        ?.map((e) => getCalificacionesFirestoreData(e, true))
        .toList() ??
    [];
