import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ServiciosRecord extends FirestoreRecord {
  ServiciosRecord._(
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

  // "contraofertas" field.
  List<ContraofertasStruct>? _contraofertas;
  List<ContraofertasStruct> get contraofertas => _contraofertas ?? const [];
  bool hasContraofertas() => _contraofertas != null;

  // "emergencia" field.
  EmergenciaStruct? _emergencia;
  EmergenciaStruct get emergencia => _emergencia ?? EmergenciaStruct();
  bool hasEmergencia() => _emergencia != null;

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
    _contraofertas = getStructList(
      snapshotData['contraofertas'],
      ContraofertasStruct.fromMap,
    );
    _emergencia = snapshotData['emergencia'] is EmergenciaStruct
        ? snapshotData['emergencia']
        : EmergenciaStruct.maybeFromMap(snapshotData['emergencia']);
    _imagenesEnvio = getDataList(snapshotData['imagenesEnvio']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('servicios');

  static Stream<ServiciosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ServiciosRecord.fromSnapshot(s));

  static Future<ServiciosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ServiciosRecord.fromSnapshot(s));

  static ServiciosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ServiciosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ServiciosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ServiciosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ServiciosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ServiciosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createServiciosRecordData({
  InfoRegistroStruct? dataConductor,
  DireccionesStruct? serviceInfo,
  double? precioBase,
  TimesStruct? times,
  String? estado,
  DocumentReference? idconductor,
  EmergenciaStruct? emergencia,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'data_conductor': InfoRegistroStruct().toMap(),
      'service_info': DireccionesStruct().toMap(),
      'precio_base': precioBase,
      'times': TimesStruct().toMap(),
      'estado': estado,
      'idconductor': idconductor,
      'emergencia': EmergenciaStruct().toMap(),
    }.withoutNulls,
  );

  // Handle nested data for "data_conductor" field.
  addInfoRegistroStructData(firestoreData, dataConductor, 'data_conductor');

  // Handle nested data for "service_info" field.
  addDireccionesStructData(firestoreData, serviceInfo, 'service_info');

  // Handle nested data for "times" field.
  addTimesStructData(firestoreData, times, 'times');

  // Handle nested data for "emergencia" field.
  addEmergenciaStructData(firestoreData, emergencia, 'emergencia');

  return firestoreData;
}

class ServiciosRecordDocumentEquality implements Equality<ServiciosRecord> {
  const ServiciosRecordDocumentEquality();

  @override
  bool equals(ServiciosRecord? e1, ServiciosRecord? e2) {
    const listEquality = ListEquality();
    return e1?.dataConductor == e2?.dataConductor &&
        e1?.serviceInfo == e2?.serviceInfo &&
        e1?.precioBase == e2?.precioBase &&
        e1?.times == e2?.times &&
        listEquality.equals(e1?.chat, e2?.chat) &&
        e1?.estado == e2?.estado &&
        e1?.idconductor == e2?.idconductor &&
        listEquality.equals(e1?.contraofertas, e2?.contraofertas) &&
        e1?.emergencia == e2?.emergencia &&
        listEquality.equals(e1?.imagenesEnvio, e2?.imagenesEnvio);
  }

  @override
  int hash(ServiciosRecord? e) => const ListEquality().hash([
        e?.dataConductor,
        e?.serviceInfo,
        e?.precioBase,
        e?.times,
        e?.chat,
        e?.estado,
        e?.idconductor,
        e?.contraofertas,
        e?.emergencia,
        e?.imagenesEnvio
      ]);

  @override
  bool isValidKey(Object? o) => o is ServiciosRecord;
}
