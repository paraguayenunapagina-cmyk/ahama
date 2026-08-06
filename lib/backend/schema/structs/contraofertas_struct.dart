// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ContraofertasStruct extends FFFirebaseStruct {
  ContraofertasStruct({
    DocumentReference? id,
    double? valor,
    String? fecha,
    InfoRegistroStruct? infoConductor,
    LatLng? coordenadas,
    String? nombre,
    CalificacionStruct? ratingConductor,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _valor = valor,
        _fecha = fecha,
        _infoConductor = infoConductor,
        _coordenadas = coordenadas,
        _nombre = nombre,
        _ratingConductor = ratingConductor,
        super(firestoreUtilData);

  // "id" field.
  DocumentReference? _id;
  DocumentReference? get id => _id;
  set id(DocumentReference? val) => _id = val;

  bool hasId() => _id != null;

  // "valor" field.
  double? _valor;
  double get valor => _valor ?? 0.0;
  set valor(double? val) => _valor = val;

  void incrementValor(double amount) => valor = valor + amount;

  bool hasValor() => _valor != null;

  // "fecha" field.
  String? _fecha;
  String get fecha => _fecha ?? '';
  set fecha(String? val) => _fecha = val;

  bool hasFecha() => _fecha != null;

  // "infoConductor" field.
  InfoRegistroStruct? _infoConductor;
  InfoRegistroStruct get infoConductor =>
      _infoConductor ?? InfoRegistroStruct();
  set infoConductor(InfoRegistroStruct? val) => _infoConductor = val;

  void updateInfoConductor(Function(InfoRegistroStruct) updateFn) {
    updateFn(_infoConductor ??= InfoRegistroStruct());
  }

  bool hasInfoConductor() => _infoConductor != null;

  // "coordenadas" field.
  LatLng? _coordenadas;
  LatLng? get coordenadas => _coordenadas;
  set coordenadas(LatLng? val) => _coordenadas = val;

  bool hasCoordenadas() => _coordenadas != null;

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  set nombre(String? val) => _nombre = val;

  bool hasNombre() => _nombre != null;

  // "ratingConductor" field.
  CalificacionStruct? _ratingConductor;
  CalificacionStruct get ratingConductor =>
      _ratingConductor ?? CalificacionStruct();
  set ratingConductor(CalificacionStruct? val) => _ratingConductor = val;

  void updateRatingConductor(Function(CalificacionStruct) updateFn) {
    updateFn(_ratingConductor ??= CalificacionStruct());
  }

  bool hasRatingConductor() => _ratingConductor != null;

  static ContraofertasStruct fromMap(Map<String, dynamic> data) =>
      ContraofertasStruct(
        id: data['id'] as DocumentReference?,
        valor: castToType<double>(data['valor']),
        fecha: data['fecha'] as String?,
        infoConductor: data['infoConductor'] is InfoRegistroStruct
            ? data['infoConductor']
            : InfoRegistroStruct.maybeFromMap(data['infoConductor']),
        coordenadas: data['coordenadas'] as LatLng?,
        nombre: data['nombre'] as String?,
        ratingConductor: data['ratingConductor'] is CalificacionStruct
            ? data['ratingConductor']
            : CalificacionStruct.maybeFromMap(data['ratingConductor']),
      );

  static ContraofertasStruct? maybeFromMap(dynamic data) => data is Map
      ? ContraofertasStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'valor': _valor,
        'fecha': _fecha,
        'infoConductor': _infoConductor?.toMap(),
        'coordenadas': _coordenadas,
        'nombre': _nombre,
        'ratingConductor': _ratingConductor?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.DocumentReference,
        ),
        'valor': serializeParam(
          _valor,
          ParamType.double,
        ),
        'fecha': serializeParam(
          _fecha,
          ParamType.String,
        ),
        'infoConductor': serializeParam(
          _infoConductor,
          ParamType.DataStruct,
        ),
        'coordenadas': serializeParam(
          _coordenadas,
          ParamType.LatLng,
        ),
        'nombre': serializeParam(
          _nombre,
          ParamType.String,
        ),
        'ratingConductor': serializeParam(
          _ratingConductor,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static ContraofertasStruct fromSerializableMap(Map<String, dynamic> data) =>
      ContraofertasStruct(
        id: deserializeParam(
          data['id'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['users'],
        ),
        valor: deserializeParam(
          data['valor'],
          ParamType.double,
          false,
        ),
        fecha: deserializeParam(
          data['fecha'],
          ParamType.String,
          false,
        ),
        infoConductor: deserializeStructParam(
          data['infoConductor'],
          ParamType.DataStruct,
          false,
          structBuilder: InfoRegistroStruct.fromSerializableMap,
        ),
        coordenadas: deserializeParam(
          data['coordenadas'],
          ParamType.LatLng,
          false,
        ),
        nombre: deserializeParam(
          data['nombre'],
          ParamType.String,
          false,
        ),
        ratingConductor: deserializeStructParam(
          data['ratingConductor'],
          ParamType.DataStruct,
          false,
          structBuilder: CalificacionStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'ContraofertasStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ContraofertasStruct &&
        id == other.id &&
        valor == other.valor &&
        fecha == other.fecha &&
        infoConductor == other.infoConductor &&
        coordenadas == other.coordenadas &&
        nombre == other.nombre &&
        ratingConductor == other.ratingConductor;
  }

  @override
  int get hashCode => const ListEquality().hash(
      [id, valor, fecha, infoConductor, coordenadas, nombre, ratingConductor]);
}

ContraofertasStruct createContraofertasStruct({
  DocumentReference? id,
  double? valor,
  String? fecha,
  InfoRegistroStruct? infoConductor,
  LatLng? coordenadas,
  String? nombre,
  CalificacionStruct? ratingConductor,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ContraofertasStruct(
      id: id,
      valor: valor,
      fecha: fecha,
      infoConductor:
          infoConductor ?? (clearUnsetFields ? InfoRegistroStruct() : null),
      coordenadas: coordenadas,
      nombre: nombre,
      ratingConductor:
          ratingConductor ?? (clearUnsetFields ? CalificacionStruct() : null),
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ContraofertasStruct? updateContraofertasStruct(
  ContraofertasStruct? contraofertas, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    contraofertas
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addContraofertasStructData(
  Map<String, dynamic> firestoreData,
  ContraofertasStruct? contraofertas,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (contraofertas == null) {
    return;
  }
  if (contraofertas.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && contraofertas.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final contraofertasData =
      getContraofertasFirestoreData(contraofertas, forFieldValue);
  final nestedData =
      contraofertasData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = contraofertas.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getContraofertasFirestoreData(
  ContraofertasStruct? contraofertas, [
  bool forFieldValue = false,
]) {
  if (contraofertas == null) {
    return {};
  }
  final firestoreData = mapToFirestore(contraofertas.toMap());

  // Handle nested data for "infoConductor" field.
  addInfoRegistroStructData(
    firestoreData,
    contraofertas.hasInfoConductor() ? contraofertas.infoConductor : null,
    'infoConductor',
    forFieldValue,
  );

  // Handle nested data for "ratingConductor" field.
  addCalificacionStructData(
    firestoreData,
    contraofertas.hasRatingConductor() ? contraofertas.ratingConductor : null,
    'ratingConductor',
    forFieldValue,
  );

  // Add any Firestore field values
  mapToFirestore(contraofertas.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getContraofertasListFirestoreData(
  List<ContraofertasStruct>? contraofertass,
) =>
    contraofertass
        ?.map((e) => getContraofertasFirestoreData(e, true))
        .toList() ??
    [];
