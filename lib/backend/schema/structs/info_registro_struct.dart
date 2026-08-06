// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class InfoRegistroStruct extends FFFirebaseStruct {
  InfoRegistroStruct({
    String? perfil,
    String? cedulaTrasera,
    String? cedulaFrontal,
    String? licenciaFrontal,
    String? poliza,
    String? tarjetaPropiedad,
    String? vehiculo,
    String? categoria,
    String? placas,
    String? ano,
    String? modelo,
    String? marca,
    String? licenciaTrasera,
    String? estado,
    bool? conectado,
    DocumentReference? idservicio,
    String? nombre,
    String? apellido,
    String? telefono,
    CalificacionStruct? calificacion,
    bool? paqueteria,
    String? deviceid,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _perfil = perfil,
        _cedulaTrasera = cedulaTrasera,
        _cedulaFrontal = cedulaFrontal,
        _licenciaFrontal = licenciaFrontal,
        _poliza = poliza,
        _tarjetaPropiedad = tarjetaPropiedad,
        _vehiculo = vehiculo,
        _categoria = categoria,
        _placas = placas,
        _ano = ano,
        _modelo = modelo,
        _marca = marca,
        _licenciaTrasera = licenciaTrasera,
        _estado = estado,
        _conectado = conectado,
        _idservicio = idservicio,
        _nombre = nombre,
        _apellido = apellido,
        _telefono = telefono,
        _calificacion = calificacion,
        _paqueteria = paqueteria,
        _deviceid = deviceid,
        super(firestoreUtilData);

  // "perfil" field.
  String? _perfil;
  String get perfil => _perfil ?? '';
  set perfil(String? val) => _perfil = val;

  bool hasPerfil() => _perfil != null;

  // "cedulaTrasera" field.
  String? _cedulaTrasera;
  String get cedulaTrasera => _cedulaTrasera ?? '';
  set cedulaTrasera(String? val) => _cedulaTrasera = val;

  bool hasCedulaTrasera() => _cedulaTrasera != null;

  // "cedulaFrontal" field.
  String? _cedulaFrontal;
  String get cedulaFrontal => _cedulaFrontal ?? '';
  set cedulaFrontal(String? val) => _cedulaFrontal = val;

  bool hasCedulaFrontal() => _cedulaFrontal != null;

  // "licenciaFrontal" field.
  String? _licenciaFrontal;
  String get licenciaFrontal => _licenciaFrontal ?? '';
  set licenciaFrontal(String? val) => _licenciaFrontal = val;

  bool hasLicenciaFrontal() => _licenciaFrontal != null;

  // "poliza" field.
  String? _poliza;
  String get poliza => _poliza ?? '';
  set poliza(String? val) => _poliza = val;

  bool hasPoliza() => _poliza != null;

  // "tarjetaPropiedad" field.
  String? _tarjetaPropiedad;
  String get tarjetaPropiedad => _tarjetaPropiedad ?? '';
  set tarjetaPropiedad(String? val) => _tarjetaPropiedad = val;

  bool hasTarjetaPropiedad() => _tarjetaPropiedad != null;

  // "vehiculo" field.
  String? _vehiculo;
  String get vehiculo => _vehiculo ?? '';
  set vehiculo(String? val) => _vehiculo = val;

  bool hasVehiculo() => _vehiculo != null;

  // "categoria" field.
  String? _categoria;
  String get categoria => _categoria ?? '';
  set categoria(String? val) => _categoria = val;

  bool hasCategoria() => _categoria != null;

  // "placas" field.
  String? _placas;
  String get placas => _placas ?? '';
  set placas(String? val) => _placas = val;

  bool hasPlacas() => _placas != null;

  // "ano" field.
  String? _ano;
  String get ano => _ano ?? '';
  set ano(String? val) => _ano = val;

  bool hasAno() => _ano != null;

  // "modelo" field.
  String? _modelo;
  String get modelo => _modelo ?? '';
  set modelo(String? val) => _modelo = val;

  bool hasModelo() => _modelo != null;

  // "marca" field.
  String? _marca;
  String get marca => _marca ?? '';
  set marca(String? val) => _marca = val;

  bool hasMarca() => _marca != null;

  // "licenciaTrasera" field.
  String? _licenciaTrasera;
  String get licenciaTrasera => _licenciaTrasera ?? '';
  set licenciaTrasera(String? val) => _licenciaTrasera = val;

  bool hasLicenciaTrasera() => _licenciaTrasera != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  set estado(String? val) => _estado = val;

  bool hasEstado() => _estado != null;

  // "conectado" field.
  bool? _conectado;
  bool get conectado => _conectado ?? false;
  set conectado(bool? val) => _conectado = val;

  bool hasConectado() => _conectado != null;

  // "idservicio" field.
  DocumentReference? _idservicio;
  DocumentReference? get idservicio => _idservicio;
  set idservicio(DocumentReference? val) => _idservicio = val;

  bool hasIdservicio() => _idservicio != null;

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  set nombre(String? val) => _nombre = val;

  bool hasNombre() => _nombre != null;

  // "apellido" field.
  String? _apellido;
  String get apellido => _apellido ?? '';
  set apellido(String? val) => _apellido = val;

  bool hasApellido() => _apellido != null;

  // "telefono" field.
  String? _telefono;
  String get telefono => _telefono ?? '';
  set telefono(String? val) => _telefono = val;

  bool hasTelefono() => _telefono != null;

  // "calificacion" field.
  CalificacionStruct? _calificacion;
  CalificacionStruct get calificacion => _calificacion ?? CalificacionStruct();
  set calificacion(CalificacionStruct? val) => _calificacion = val;

  void updateCalificacion(Function(CalificacionStruct) updateFn) {
    updateFn(_calificacion ??= CalificacionStruct());
  }

  bool hasCalificacion() => _calificacion != null;

  // "paqueteria" field.
  bool? _paqueteria;
  bool get paqueteria => _paqueteria ?? false;
  set paqueteria(bool? val) => _paqueteria = val;

  bool hasPaqueteria() => _paqueteria != null;

  // "deviceid" field.
  String? _deviceid;
  String get deviceid => _deviceid ?? '';
  set deviceid(String? val) => _deviceid = val;

  bool hasDeviceid() => _deviceid != null;

  static InfoRegistroStruct fromMap(Map<String, dynamic> data) =>
      InfoRegistroStruct(
        perfil: data['perfil'] as String?,
        cedulaTrasera: data['cedulaTrasera'] as String?,
        cedulaFrontal: data['cedulaFrontal'] as String?,
        licenciaFrontal: data['licenciaFrontal'] as String?,
        poliza: data['poliza'] as String?,
        tarjetaPropiedad: data['tarjetaPropiedad'] as String?,
        vehiculo: data['vehiculo'] as String?,
        categoria: data['categoria'] as String?,
        placas: data['placas'] as String?,
        ano: data['ano'] as String?,
        modelo: data['modelo'] as String?,
        marca: data['marca'] as String?,
        licenciaTrasera: data['licenciaTrasera'] as String?,
        estado: data['estado'] as String?,
        conectado: data['conectado'] as bool?,
        idservicio: data['idservicio'] as DocumentReference?,
        nombre: data['nombre'] as String?,
        apellido: data['apellido'] as String?,
        telefono: data['telefono'] as String?,
        calificacion: data['calificacion'] is CalificacionStruct
            ? data['calificacion']
            : CalificacionStruct.maybeFromMap(data['calificacion']),
        paqueteria: data['paqueteria'] as bool?,
        deviceid: data['deviceid'] as String?,
      );

  static InfoRegistroStruct? maybeFromMap(dynamic data) => data is Map
      ? InfoRegistroStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'perfil': _perfil,
        'cedulaTrasera': _cedulaTrasera,
        'cedulaFrontal': _cedulaFrontal,
        'licenciaFrontal': _licenciaFrontal,
        'poliza': _poliza,
        'tarjetaPropiedad': _tarjetaPropiedad,
        'vehiculo': _vehiculo,
        'categoria': _categoria,
        'placas': _placas,
        'ano': _ano,
        'modelo': _modelo,
        'marca': _marca,
        'licenciaTrasera': _licenciaTrasera,
        'estado': _estado,
        'conectado': _conectado,
        'idservicio': _idservicio,
        'nombre': _nombre,
        'apellido': _apellido,
        'telefono': _telefono,
        'calificacion': _calificacion?.toMap(),
        'paqueteria': _paqueteria,
        'deviceid': _deviceid,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'perfil': serializeParam(
          _perfil,
          ParamType.String,
        ),
        'cedulaTrasera': serializeParam(
          _cedulaTrasera,
          ParamType.String,
        ),
        'cedulaFrontal': serializeParam(
          _cedulaFrontal,
          ParamType.String,
        ),
        'licenciaFrontal': serializeParam(
          _licenciaFrontal,
          ParamType.String,
        ),
        'poliza': serializeParam(
          _poliza,
          ParamType.String,
        ),
        'tarjetaPropiedad': serializeParam(
          _tarjetaPropiedad,
          ParamType.String,
        ),
        'vehiculo': serializeParam(
          _vehiculo,
          ParamType.String,
        ),
        'categoria': serializeParam(
          _categoria,
          ParamType.String,
        ),
        'placas': serializeParam(
          _placas,
          ParamType.String,
        ),
        'ano': serializeParam(
          _ano,
          ParamType.String,
        ),
        'modelo': serializeParam(
          _modelo,
          ParamType.String,
        ),
        'marca': serializeParam(
          _marca,
          ParamType.String,
        ),
        'licenciaTrasera': serializeParam(
          _licenciaTrasera,
          ParamType.String,
        ),
        'estado': serializeParam(
          _estado,
          ParamType.String,
        ),
        'conectado': serializeParam(
          _conectado,
          ParamType.bool,
        ),
        'idservicio': serializeParam(
          _idservicio,
          ParamType.DocumentReference,
        ),
        'nombre': serializeParam(
          _nombre,
          ParamType.String,
        ),
        'apellido': serializeParam(
          _apellido,
          ParamType.String,
        ),
        'telefono': serializeParam(
          _telefono,
          ParamType.String,
        ),
        'calificacion': serializeParam(
          _calificacion,
          ParamType.DataStruct,
        ),
        'paqueteria': serializeParam(
          _paqueteria,
          ParamType.bool,
        ),
        'deviceid': serializeParam(
          _deviceid,
          ParamType.String,
        ),
      }.withoutNulls;

  static InfoRegistroStruct fromSerializableMap(Map<String, dynamic> data) =>
      InfoRegistroStruct(
        perfil: deserializeParam(
          data['perfil'],
          ParamType.String,
          false,
        ),
        cedulaTrasera: deserializeParam(
          data['cedulaTrasera'],
          ParamType.String,
          false,
        ),
        cedulaFrontal: deserializeParam(
          data['cedulaFrontal'],
          ParamType.String,
          false,
        ),
        licenciaFrontal: deserializeParam(
          data['licenciaFrontal'],
          ParamType.String,
          false,
        ),
        poliza: deserializeParam(
          data['poliza'],
          ParamType.String,
          false,
        ),
        tarjetaPropiedad: deserializeParam(
          data['tarjetaPropiedad'],
          ParamType.String,
          false,
        ),
        vehiculo: deserializeParam(
          data['vehiculo'],
          ParamType.String,
          false,
        ),
        categoria: deserializeParam(
          data['categoria'],
          ParamType.String,
          false,
        ),
        placas: deserializeParam(
          data['placas'],
          ParamType.String,
          false,
        ),
        ano: deserializeParam(
          data['ano'],
          ParamType.String,
          false,
        ),
        modelo: deserializeParam(
          data['modelo'],
          ParamType.String,
          false,
        ),
        marca: deserializeParam(
          data['marca'],
          ParamType.String,
          false,
        ),
        licenciaTrasera: deserializeParam(
          data['licenciaTrasera'],
          ParamType.String,
          false,
        ),
        estado: deserializeParam(
          data['estado'],
          ParamType.String,
          false,
        ),
        conectado: deserializeParam(
          data['conectado'],
          ParamType.bool,
          false,
        ),
        idservicio: deserializeParam(
          data['idservicio'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['servicios'],
        ),
        nombre: deserializeParam(
          data['nombre'],
          ParamType.String,
          false,
        ),
        apellido: deserializeParam(
          data['apellido'],
          ParamType.String,
          false,
        ),
        telefono: deserializeParam(
          data['telefono'],
          ParamType.String,
          false,
        ),
        calificacion: deserializeStructParam(
          data['calificacion'],
          ParamType.DataStruct,
          false,
          structBuilder: CalificacionStruct.fromSerializableMap,
        ),
        paqueteria: deserializeParam(
          data['paqueteria'],
          ParamType.bool,
          false,
        ),
        deviceid: deserializeParam(
          data['deviceid'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'InfoRegistroStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is InfoRegistroStruct &&
        perfil == other.perfil &&
        cedulaTrasera == other.cedulaTrasera &&
        cedulaFrontal == other.cedulaFrontal &&
        licenciaFrontal == other.licenciaFrontal &&
        poliza == other.poliza &&
        tarjetaPropiedad == other.tarjetaPropiedad &&
        vehiculo == other.vehiculo &&
        categoria == other.categoria &&
        placas == other.placas &&
        ano == other.ano &&
        modelo == other.modelo &&
        marca == other.marca &&
        licenciaTrasera == other.licenciaTrasera &&
        estado == other.estado &&
        conectado == other.conectado &&
        idservicio == other.idservicio &&
        nombre == other.nombre &&
        apellido == other.apellido &&
        telefono == other.telefono &&
        calificacion == other.calificacion &&
        paqueteria == other.paqueteria &&
        deviceid == other.deviceid;
  }

  @override
  int get hashCode => const ListEquality().hash([
        perfil,
        cedulaTrasera,
        cedulaFrontal,
        licenciaFrontal,
        poliza,
        tarjetaPropiedad,
        vehiculo,
        categoria,
        placas,
        ano,
        modelo,
        marca,
        licenciaTrasera,
        estado,
        conectado,
        idservicio,
        nombre,
        apellido,
        telefono,
        calificacion,
        paqueteria,
        deviceid
      ]);
}

InfoRegistroStruct createInfoRegistroStruct({
  String? perfil,
  String? cedulaTrasera,
  String? cedulaFrontal,
  String? licenciaFrontal,
  String? poliza,
  String? tarjetaPropiedad,
  String? vehiculo,
  String? categoria,
  String? placas,
  String? ano,
  String? modelo,
  String? marca,
  String? licenciaTrasera,
  String? estado,
  bool? conectado,
  DocumentReference? idservicio,
  String? nombre,
  String? apellido,
  String? telefono,
  CalificacionStruct? calificacion,
  bool? paqueteria,
  String? deviceid,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    InfoRegistroStruct(
      perfil: perfil,
      cedulaTrasera: cedulaTrasera,
      cedulaFrontal: cedulaFrontal,
      licenciaFrontal: licenciaFrontal,
      poliza: poliza,
      tarjetaPropiedad: tarjetaPropiedad,
      vehiculo: vehiculo,
      categoria: categoria,
      placas: placas,
      ano: ano,
      modelo: modelo,
      marca: marca,
      licenciaTrasera: licenciaTrasera,
      estado: estado,
      conectado: conectado,
      idservicio: idservicio,
      nombre: nombre,
      apellido: apellido,
      telefono: telefono,
      calificacion:
          calificacion ?? (clearUnsetFields ? CalificacionStruct() : null),
      paqueteria: paqueteria,
      deviceid: deviceid,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

InfoRegistroStruct? updateInfoRegistroStruct(
  InfoRegistroStruct? infoRegistro, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    infoRegistro
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addInfoRegistroStructData(
  Map<String, dynamic> firestoreData,
  InfoRegistroStruct? infoRegistro,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (infoRegistro == null) {
    return;
  }
  if (infoRegistro.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && infoRegistro.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final infoRegistroData =
      getInfoRegistroFirestoreData(infoRegistro, forFieldValue);
  final nestedData =
      infoRegistroData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = infoRegistro.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getInfoRegistroFirestoreData(
  InfoRegistroStruct? infoRegistro, [
  bool forFieldValue = false,
]) {
  if (infoRegistro == null) {
    return {};
  }
  final firestoreData = mapToFirestore(infoRegistro.toMap());

  // Handle nested data for "calificacion" field.
  addCalificacionStructData(
    firestoreData,
    infoRegistro.hasCalificacion() ? infoRegistro.calificacion : null,
    'calificacion',
    forFieldValue,
  );

  // Add any Firestore field values
  mapToFirestore(infoRegistro.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getInfoRegistroListFirestoreData(
  List<InfoRegistroStruct>? infoRegistros,
) =>
    infoRegistros?.map((e) => getInfoRegistroFirestoreData(e, true)).toList() ??
    [];
