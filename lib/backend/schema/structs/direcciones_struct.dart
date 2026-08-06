// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DireccionesStruct extends FFFirebaseStruct {
  DireccionesStruct({
    LatLng? coordenadasOrigen,
    LatLng? coordenadasDestino,
    String? direccionOrigen,
    String? direccionDestino,
    String? precio,
    String? metodo,
    String? categoria,
    String? tipoServicio,
    String? nombreUsuario,
    String? telefonoUsuario,
    String? apellidoUsuario,
    String? correoUsuario,
    DocumentReference? idUsuario,
    String? fotoUsuario,
    DocumentReference? idconductor,
    CalificacionStruct? ratingUsuario,
    String? zonaid,
    String? categoriaId,
    String? metodoPagoSrc,
    String? nota,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _coordenadasOrigen = coordenadasOrigen,
        _coordenadasDestino = coordenadasDestino,
        _direccionOrigen = direccionOrigen,
        _direccionDestino = direccionDestino,
        _precio = precio,
        _metodo = metodo,
        _categoria = categoria,
        _tipoServicio = tipoServicio,
        _nombreUsuario = nombreUsuario,
        _telefonoUsuario = telefonoUsuario,
        _apellidoUsuario = apellidoUsuario,
        _correoUsuario = correoUsuario,
        _idUsuario = idUsuario,
        _fotoUsuario = fotoUsuario,
        _idconductor = idconductor,
        _ratingUsuario = ratingUsuario,
        _zonaid = zonaid,
        _categoriaId = categoriaId,
        _metodoPagoSrc = metodoPagoSrc,
        _nota = nota,
        super(firestoreUtilData);

  // "coordenadasOrigen" field.
  LatLng? _coordenadasOrigen;
  LatLng? get coordenadasOrigen => _coordenadasOrigen;
  set coordenadasOrigen(LatLng? val) => _coordenadasOrigen = val;

  bool hasCoordenadasOrigen() => _coordenadasOrigen != null;

  // "coordenadasDestino" field.
  LatLng? _coordenadasDestino;
  LatLng? get coordenadasDestino => _coordenadasDestino;
  set coordenadasDestino(LatLng? val) => _coordenadasDestino = val;

  bool hasCoordenadasDestino() => _coordenadasDestino != null;

  // "direccionOrigen" field.
  String? _direccionOrigen;
  String get direccionOrigen => _direccionOrigen ?? '';
  set direccionOrigen(String? val) => _direccionOrigen = val;

  bool hasDireccionOrigen() => _direccionOrigen != null;

  // "direccionDestino" field.
  String? _direccionDestino;
  String get direccionDestino => _direccionDestino ?? '';
  set direccionDestino(String? val) => _direccionDestino = val;

  bool hasDireccionDestino() => _direccionDestino != null;

  // "precio" field.
  String? _precio;
  String get precio => _precio ?? '';
  set precio(String? val) => _precio = val;

  bool hasPrecio() => _precio != null;

  // "metodo" field.
  String? _metodo;
  String get metodo => _metodo ?? '';
  set metodo(String? val) => _metodo = val;

  bool hasMetodo() => _metodo != null;

  // "categoria" field.
  String? _categoria;
  String get categoria => _categoria ?? '';
  set categoria(String? val) => _categoria = val;

  bool hasCategoria() => _categoria != null;

  // "tipoServicio" field.
  String? _tipoServicio;
  String get tipoServicio => _tipoServicio ?? '';
  set tipoServicio(String? val) => _tipoServicio = val;

  bool hasTipoServicio() => _tipoServicio != null;

  // "nombreUsuario" field.
  String? _nombreUsuario;
  String get nombreUsuario => _nombreUsuario ?? '';
  set nombreUsuario(String? val) => _nombreUsuario = val;

  bool hasNombreUsuario() => _nombreUsuario != null;

  // "telefonoUsuario" field.
  String? _telefonoUsuario;
  String get telefonoUsuario => _telefonoUsuario ?? '';
  set telefonoUsuario(String? val) => _telefonoUsuario = val;

  bool hasTelefonoUsuario() => _telefonoUsuario != null;

  // "apellidoUsuario" field.
  String? _apellidoUsuario;
  String get apellidoUsuario => _apellidoUsuario ?? '';
  set apellidoUsuario(String? val) => _apellidoUsuario = val;

  bool hasApellidoUsuario() => _apellidoUsuario != null;

  // "correoUsuario" field.
  String? _correoUsuario;
  String get correoUsuario => _correoUsuario ?? '';
  set correoUsuario(String? val) => _correoUsuario = val;

  bool hasCorreoUsuario() => _correoUsuario != null;

  // "idUsuario" field.
  DocumentReference? _idUsuario;
  DocumentReference? get idUsuario => _idUsuario;
  set idUsuario(DocumentReference? val) => _idUsuario = val;

  bool hasIdUsuario() => _idUsuario != null;

  // "fotoUsuario" field.
  String? _fotoUsuario;
  String get fotoUsuario => _fotoUsuario ?? '';
  set fotoUsuario(String? val) => _fotoUsuario = val;

  bool hasFotoUsuario() => _fotoUsuario != null;

  // "idconductor" field.
  DocumentReference? _idconductor;
  DocumentReference? get idconductor => _idconductor;
  set idconductor(DocumentReference? val) => _idconductor = val;

  bool hasIdconductor() => _idconductor != null;

  // "ratingUsuario" field.
  CalificacionStruct? _ratingUsuario;
  CalificacionStruct get ratingUsuario =>
      _ratingUsuario ?? CalificacionStruct();
  set ratingUsuario(CalificacionStruct? val) => _ratingUsuario = val;

  void updateRatingUsuario(Function(CalificacionStruct) updateFn) {
    updateFn(_ratingUsuario ??= CalificacionStruct());
  }

  bool hasRatingUsuario() => _ratingUsuario != null;

  // "zonaid" field.
  String? _zonaid;
  String get zonaid => _zonaid ?? '';
  set zonaid(String? val) => _zonaid = val;

  bool hasZonaid() => _zonaid != null;

  // "categoriaId" field.
  String? _categoriaId;
  String get categoriaId => _categoriaId ?? '';
  set categoriaId(String? val) => _categoriaId = val;

  bool hasCategoriaId() => _categoriaId != null;

  // "metodoPagoSrc" field.
  String? _metodoPagoSrc;
  String get metodoPagoSrc => _metodoPagoSrc ?? '';
  set metodoPagoSrc(String? val) => _metodoPagoSrc = val;

  bool hasMetodoPagoSrc() => _metodoPagoSrc != null;

  // "nota" field.
  String? _nota;
  String get nota => _nota ?? '';
  set nota(String? val) => _nota = val;

  bool hasNota() => _nota != null;

  static DireccionesStruct fromMap(Map<String, dynamic> data) =>
      DireccionesStruct(
        coordenadasOrigen: data['coordenadasOrigen'] as LatLng?,
        coordenadasDestino: data['coordenadasDestino'] as LatLng?,
        direccionOrigen: data['direccionOrigen'] as String?,
        direccionDestino: data['direccionDestino'] as String?,
        precio: data['precio'] as String?,
        metodo: data['metodo'] as String?,
        categoria: data['categoria'] as String?,
        tipoServicio: data['tipoServicio'] as String?,
        nombreUsuario: data['nombreUsuario'] as String?,
        telefonoUsuario: data['telefonoUsuario'] as String?,
        apellidoUsuario: data['apellidoUsuario'] as String?,
        correoUsuario: data['correoUsuario'] as String?,
        idUsuario: data['idUsuario'] as DocumentReference?,
        fotoUsuario: data['fotoUsuario'] as String?,
        idconductor: data['idconductor'] as DocumentReference?,
        ratingUsuario: data['ratingUsuario'] is CalificacionStruct
            ? data['ratingUsuario']
            : CalificacionStruct.maybeFromMap(data['ratingUsuario']),
        zonaid: data['zonaid'] as String?,
        categoriaId: data['categoriaId'] as String?,
        metodoPagoSrc: data['metodoPagoSrc'] as String?,
        nota: data['nota'] as String?,
      );

  static DireccionesStruct? maybeFromMap(dynamic data) => data is Map
      ? DireccionesStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'coordenadasOrigen': _coordenadasOrigen,
        'coordenadasDestino': _coordenadasDestino,
        'direccionOrigen': _direccionOrigen,
        'direccionDestino': _direccionDestino,
        'precio': _precio,
        'metodo': _metodo,
        'categoria': _categoria,
        'tipoServicio': _tipoServicio,
        'nombreUsuario': _nombreUsuario,
        'telefonoUsuario': _telefonoUsuario,
        'apellidoUsuario': _apellidoUsuario,
        'correoUsuario': _correoUsuario,
        'idUsuario': _idUsuario,
        'fotoUsuario': _fotoUsuario,
        'idconductor': _idconductor,
        'ratingUsuario': _ratingUsuario?.toMap(),
        'zonaid': _zonaid,
        'categoriaId': _categoriaId,
        'metodoPagoSrc': _metodoPagoSrc,
        'nota': _nota,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'coordenadasOrigen': serializeParam(
          _coordenadasOrigen,
          ParamType.LatLng,
        ),
        'coordenadasDestino': serializeParam(
          _coordenadasDestino,
          ParamType.LatLng,
        ),
        'direccionOrigen': serializeParam(
          _direccionOrigen,
          ParamType.String,
        ),
        'direccionDestino': serializeParam(
          _direccionDestino,
          ParamType.String,
        ),
        'precio': serializeParam(
          _precio,
          ParamType.String,
        ),
        'metodo': serializeParam(
          _metodo,
          ParamType.String,
        ),
        'categoria': serializeParam(
          _categoria,
          ParamType.String,
        ),
        'tipoServicio': serializeParam(
          _tipoServicio,
          ParamType.String,
        ),
        'nombreUsuario': serializeParam(
          _nombreUsuario,
          ParamType.String,
        ),
        'telefonoUsuario': serializeParam(
          _telefonoUsuario,
          ParamType.String,
        ),
        'apellidoUsuario': serializeParam(
          _apellidoUsuario,
          ParamType.String,
        ),
        'correoUsuario': serializeParam(
          _correoUsuario,
          ParamType.String,
        ),
        'idUsuario': serializeParam(
          _idUsuario,
          ParamType.DocumentReference,
        ),
        'fotoUsuario': serializeParam(
          _fotoUsuario,
          ParamType.String,
        ),
        'idconductor': serializeParam(
          _idconductor,
          ParamType.DocumentReference,
        ),
        'ratingUsuario': serializeParam(
          _ratingUsuario,
          ParamType.DataStruct,
        ),
        'zonaid': serializeParam(
          _zonaid,
          ParamType.String,
        ),
        'categoriaId': serializeParam(
          _categoriaId,
          ParamType.String,
        ),
        'metodoPagoSrc': serializeParam(
          _metodoPagoSrc,
          ParamType.String,
        ),
        'nota': serializeParam(
          _nota,
          ParamType.String,
        ),
      }.withoutNulls;

  static DireccionesStruct fromSerializableMap(Map<String, dynamic> data) =>
      DireccionesStruct(
        coordenadasOrigen: deserializeParam(
          data['coordenadasOrigen'],
          ParamType.LatLng,
          false,
        ),
        coordenadasDestino: deserializeParam(
          data['coordenadasDestino'],
          ParamType.LatLng,
          false,
        ),
        direccionOrigen: deserializeParam(
          data['direccionOrigen'],
          ParamType.String,
          false,
        ),
        direccionDestino: deserializeParam(
          data['direccionDestino'],
          ParamType.String,
          false,
        ),
        precio: deserializeParam(
          data['precio'],
          ParamType.String,
          false,
        ),
        metodo: deserializeParam(
          data['metodo'],
          ParamType.String,
          false,
        ),
        categoria: deserializeParam(
          data['categoria'],
          ParamType.String,
          false,
        ),
        tipoServicio: deserializeParam(
          data['tipoServicio'],
          ParamType.String,
          false,
        ),
        nombreUsuario: deserializeParam(
          data['nombreUsuario'],
          ParamType.String,
          false,
        ),
        telefonoUsuario: deserializeParam(
          data['telefonoUsuario'],
          ParamType.String,
          false,
        ),
        apellidoUsuario: deserializeParam(
          data['apellidoUsuario'],
          ParamType.String,
          false,
        ),
        correoUsuario: deserializeParam(
          data['correoUsuario'],
          ParamType.String,
          false,
        ),
        idUsuario: deserializeParam(
          data['idUsuario'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['users'],
        ),
        fotoUsuario: deserializeParam(
          data['fotoUsuario'],
          ParamType.String,
          false,
        ),
        idconductor: deserializeParam(
          data['idconductor'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['users'],
        ),
        ratingUsuario: deserializeStructParam(
          data['ratingUsuario'],
          ParamType.DataStruct,
          false,
          structBuilder: CalificacionStruct.fromSerializableMap,
        ),
        zonaid: deserializeParam(
          data['zonaid'],
          ParamType.String,
          false,
        ),
        categoriaId: deserializeParam(
          data['categoriaId'],
          ParamType.String,
          false,
        ),
        metodoPagoSrc: deserializeParam(
          data['metodoPagoSrc'],
          ParamType.String,
          false,
        ),
        nota: deserializeParam(
          data['nota'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'DireccionesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DireccionesStruct &&
        coordenadasOrigen == other.coordenadasOrigen &&
        coordenadasDestino == other.coordenadasDestino &&
        direccionOrigen == other.direccionOrigen &&
        direccionDestino == other.direccionDestino &&
        precio == other.precio &&
        metodo == other.metodo &&
        categoria == other.categoria &&
        tipoServicio == other.tipoServicio &&
        nombreUsuario == other.nombreUsuario &&
        telefonoUsuario == other.telefonoUsuario &&
        apellidoUsuario == other.apellidoUsuario &&
        correoUsuario == other.correoUsuario &&
        idUsuario == other.idUsuario &&
        fotoUsuario == other.fotoUsuario &&
        idconductor == other.idconductor &&
        ratingUsuario == other.ratingUsuario &&
        zonaid == other.zonaid &&
        categoriaId == other.categoriaId &&
        metodoPagoSrc == other.metodoPagoSrc &&
        nota == other.nota;
  }

  @override
  int get hashCode => const ListEquality().hash([
        coordenadasOrigen,
        coordenadasDestino,
        direccionOrigen,
        direccionDestino,
        precio,
        metodo,
        categoria,
        tipoServicio,
        nombreUsuario,
        telefonoUsuario,
        apellidoUsuario,
        correoUsuario,
        idUsuario,
        fotoUsuario,
        idconductor,
        ratingUsuario,
        zonaid,
        categoriaId,
        metodoPagoSrc,
        nota
      ]);
}

DireccionesStruct createDireccionesStruct({
  LatLng? coordenadasOrigen,
  LatLng? coordenadasDestino,
  String? direccionOrigen,
  String? direccionDestino,
  String? precio,
  String? metodo,
  String? categoria,
  String? tipoServicio,
  String? nombreUsuario,
  String? telefonoUsuario,
  String? apellidoUsuario,
  String? correoUsuario,
  DocumentReference? idUsuario,
  String? fotoUsuario,
  DocumentReference? idconductor,
  CalificacionStruct? ratingUsuario,
  String? zonaid,
  String? categoriaId,
  String? metodoPagoSrc,
  String? nota,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DireccionesStruct(
      coordenadasOrigen: coordenadasOrigen,
      coordenadasDestino: coordenadasDestino,
      direccionOrigen: direccionOrigen,
      direccionDestino: direccionDestino,
      precio: precio,
      metodo: metodo,
      categoria: categoria,
      tipoServicio: tipoServicio,
      nombreUsuario: nombreUsuario,
      telefonoUsuario: telefonoUsuario,
      apellidoUsuario: apellidoUsuario,
      correoUsuario: correoUsuario,
      idUsuario: idUsuario,
      fotoUsuario: fotoUsuario,
      idconductor: idconductor,
      ratingUsuario:
          ratingUsuario ?? (clearUnsetFields ? CalificacionStruct() : null),
      zonaid: zonaid,
      categoriaId: categoriaId,
      metodoPagoSrc: metodoPagoSrc,
      nota: nota,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DireccionesStruct? updateDireccionesStruct(
  DireccionesStruct? direcciones, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    direcciones
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDireccionesStructData(
  Map<String, dynamic> firestoreData,
  DireccionesStruct? direcciones,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (direcciones == null) {
    return;
  }
  if (direcciones.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && direcciones.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final direccionesData =
      getDireccionesFirestoreData(direcciones, forFieldValue);
  final nestedData =
      direccionesData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = direcciones.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDireccionesFirestoreData(
  DireccionesStruct? direcciones, [
  bool forFieldValue = false,
]) {
  if (direcciones == null) {
    return {};
  }
  final firestoreData = mapToFirestore(direcciones.toMap());

  // Handle nested data for "ratingUsuario" field.
  addCalificacionStructData(
    firestoreData,
    direcciones.hasRatingUsuario() ? direcciones.ratingUsuario : null,
    'ratingUsuario',
    forFieldValue,
  );

  // Add any Firestore field values
  mapToFirestore(direcciones.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDireccionesListFirestoreData(
  List<DireccionesStruct>? direccioness,
) =>
    direccioness?.map((e) => getDireccionesFirestoreData(e, true)).toList() ??
    [];
