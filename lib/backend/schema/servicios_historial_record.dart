import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ServiciosHistorialRecord extends FirestoreRecord {
  ServiciosHistorialRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "data_conductor" field.
  InfoRegistroStruct? _dataConductor;
  InfoRegistroStruct get dataConductor =>
      _dataConductor ?? InfoRegistroStruct();
  bool hasDataConductor() => _dataConductor != null;

  // "service_info" field.
  DireccionesStruct? _serviceInfo;
  DireccionesStruct get serviceInfo => _serviceInfo ?? DireccionesStruct();
  bool hasServiceInfo() => _serviceInfo != null;

  // "precio_base" field.
  double? _precioBase;
  double get precioBase => _precioBase ?? 0.0;
  bool hasPrecioBase() => _precioBase != null;

  // "times" field.
  TimesStruct? _times;
  TimesStruct get times => _times ?? TimesStruct();
  bool hasTimes() => _times != null;

  // "chat" field.
  List<ChatStruct>? _chat;
  List<ChatStruct> get chat => _chat ?? const [];
  bool hasChat() => _chat != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "idconductor" field.
  DocumentReference? _idconductor;
  DocumentReference? get idconductor => _idconductor;
  bool hasIdconductor() => _idconductor != null;

  // "calificacion" field.
  CalificacionesStruct? _calificacion;
  CalificacionesStruct get calificacion =>
      _calificacion ?? CalificacionesStruct();
  bool hasCalificacion() => _calificacion != null;

  // "emergencia" field.
  EmergenciaStruct? _emergencia;
  EmergenciaStruct get emergencia => _emergencia ?? EmergenciaStruct();
  bool hasEmergencia() => _emergencia != null;

  // "cancelacion" field.
  CancelacionStruct? _cancelacion;
  CancelacionStruct get cancelacion => _cancelacion ?? CancelacionStruct();
  bool hasCancelacion() => _cancelacion != null;

  // "distancia" field.
  String? _distancia;
  String get distancia => _distancia ?? '';
  bool hasDistancia() => _distancia != null;

  // "porcentajeComision" field.
  int? _porcentajeComision;
  int get porcentajeComision => _porcentajeComision ?? 0;
  bool hasPorcentajeComision() => _porcentajeComision != null;

  // "imagenesEnvio" field.
  List<String>? _imagenesEnvio;
  List<String> get imagenesEnvio => _imagenesEnvio ?? const [];
  bool hasImagenesEnvio() => _imagenesEnvio != null;

  void _initializeFields() {
    _dataConductor = snapshotData['data_conductor'] is InfoRegistroStruct
        ? snapshotData['data_conductor']
        : InfoRegistroStruct.maybeFromMap(snapshotData['data_conductor']);
    _serviceInfo = snapshotData['service_info'] is DireccionesStruct
        ? snapshotData['service_info']
        : DireccionesStruct.maybeFromMap(snapshotData['service_info']);
    _precioBase = castToType<double>(snapshotData['precio_base']);
    _times = snapshotData['times'] is TimesStruct
        ? snapshotData['times']
        : TimesStruct.maybeFromMap(snapshotData['times']);
    _chat = getStructList(
      snapshotData['chat'],
      ChatStruct.fromMap,
    );
    _estado = snapshotData['estado'] as String?;
    _idconductor = snapshotData['idconductor'] as DocumentReference?;
    _calificacion = snapshotData['calificacion'] is CalificacionesStruct
        ? snapshotData['calificacion']
        : CalificacionesStruct.maybeFromMap(snapshotData['calificacion']);
    _emergencia = snapshotData['emergencia'] is EmergenciaStruct
        ? snapshotData['emergencia']
        : EmergenciaStruct.maybeFromMap(snapshotData['emergencia']);
    _cancelacion = snapshotData['cancelacion'] is CancelacionStruct
        ? snapshotData['cancelacion']
        : CancelacionStruct.maybeFromMap(snapshotData['cancelacion']);
    _distancia = snapshotData['distancia'] as String?;
    _porcentajeComision = castToType<int>(snapshotData['porcentajeComision']);
    _imagenesEnvio = getDataList(snapshotData['imagenesEnvio']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('servicios_historial');

  static Stream<ServiciosHistorialRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ServiciosHistorialRecord.fromSnapshot(s));

  static Future<ServiciosHistorialRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => ServiciosHistorialRecord.fromSnapshot(s));

  static ServiciosHistorialRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ServiciosHistorialRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ServiciosHistorialRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ServiciosHistorialRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ServiciosHistorialRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ServiciosHistorialRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createServiciosHistorialRecordData({
  InfoRegistroStruct? dataConductor,
  DireccionesStruct? serviceInfo,
  double? precioBase,
  TimesStruct? times,
  String? estado,
  DocumentReference? idconductor,
  CalificacionesStruct? calificacion,
  EmergenciaStruct? emergencia,
  CancelacionStruct? cancelacion,
  String? distancia,
  int? porcentajeComision,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'data_conductor': InfoRegistroStruct().toMap(),
      'service_info': DireccionesStruct().toMap(),
      'precio_base': precioBase,
      'times': TimesStruct().toMap(),
      'estado': estado,
      'idconductor': idconductor,
      'calificacion': CalificacionesStruct().toMap(),
      'emergencia': EmergenciaStruct().toMap(),
      'cancelacion': CancelacionStruct().toMap(),
      'distancia': distancia,
      'porcentajeComision': porcentajeComision,
    }.withoutNulls,
  );

  // Handle nested data for "data_conductor" field.
  addInfoRegistroStructData(firestoreData, dataConductor, 'data_conductor');

  // Handle nested data for "service_info" field.
  addDireccionesStructData(firestoreData, serviceInfo, 'service_info');

  // Handle nested data for "times" field.
  addTimesStructData(firestoreData, times, 'times');

  // Handle nested data for "calificacion" field.
  addCalificacionesStructData(firestoreData, calificacion, 'calificacion');

  // Handle nested data for "emergencia" field.
  addEmergenciaStructData(firestoreData, emergencia, 'emergencia');

  // Handle nested data for "cancelacion" field.
  addCancelacionStructData(firestoreData, cancelacion, 'cancelacion');

  return firestoreData;
}

class ServiciosHistorialRecordDocumentEquality
    implements Equality<ServiciosHistorialRecord> {
  const ServiciosHistorialRecordDocumentEquality();

  @override
  bool equals(ServiciosHistorialRecord? e1, ServiciosHistorialRecord? e2) {
    const listEquality = ListEquality();
    return e1?.dataConductor == e2?.dataConductor &&
        e1?.serviceInfo == e2?.serviceInfo &&
        e1?.precioBase == e2?.precioBase &&
        e1?.times == e2?.times &&
        listEquality.equals(e1?.chat, e2?.chat) &&
        e1?.estado == e2?.estado &&
        e1?.idconductor == e2?.idconductor &&
        e1?.calificacion == e2?.calificacion &&
        e1?.emergencia == e2?.emergencia &&
        e1?.cancelacion == e2?.cancelacion &&
        e1?.distancia == e2?.distancia &&
        e1?.porcentajeComision == e2?.porcentajeComision &&
        listEquality.equals(e1?.imagenesEnvio, e2?.imagenesEnvio);
  }

  @override
  int hash(ServiciosHistorialRecord? e) => const ListEquality().hash([
        e?.dataConductor,
        e?.serviceInfo,
        e?.precioBase,
        e?.times,
        e?.chat,
        e?.estado,
        e?.idconductor,
        e?.calificacion,
        e?.emergencia,
        e?.cancelacion,
        e?.distancia,
        e?.porcentajeComision,
        e?.imagenesEnvio
      ]);

  @override
  bool isValidKey(Object? o) => o is ServiciosHistorialRecord;
}
