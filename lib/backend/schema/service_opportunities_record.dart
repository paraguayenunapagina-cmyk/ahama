import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ServiceOpportunitiesRecord extends FirestoreRecord {
  ServiceOpportunitiesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "id" field.
  DocumentReference? _id;
  DocumentReference? get id => _id;
  bool hasId() => _id != null;

  // "data_conductor" field.
  InfoRegistroStruct? _dataConductor;
  InfoRegistroStruct get dataConductor =>
      _dataConductor ?? InfoRegistroStruct();
  bool hasDataConductor() => _dataConductor != null;

  // "servicio_info" field.
  DireccionesStruct? _servicioInfo;
  DireccionesStruct get servicioInfo => _servicioInfo ?? DireccionesStruct();
  bool hasServicioInfo() => _servicioInfo != null;

  // "precio_base" field.
  double? _precioBase;
  double get precioBase => _precioBase ?? 0.0;
  bool hasPrecioBase() => _precioBase != null;

  // "times" field.
  TimesStruct? _times;
  TimesStruct get times => _times ?? TimesStruct();
  bool hasTimes() => _times != null;

  // "position" field.
  PositionStruct? _position;
  PositionStruct get position => _position ?? PositionStruct();
  bool hasPosition() => _position != null;

  void _initializeFields() {
    _id = snapshotData['id'] as DocumentReference?;
    _dataConductor = snapshotData['data_conductor'] is InfoRegistroStruct
        ? snapshotData['data_conductor']
        : InfoRegistroStruct.maybeFromMap(snapshotData['data_conductor']);
    _servicioInfo = snapshotData['servicio_info'] is DireccionesStruct
        ? snapshotData['servicio_info']
        : DireccionesStruct.maybeFromMap(snapshotData['servicio_info']);
    _precioBase = castToType<double>(snapshotData['precio_base']);
    _times = snapshotData['times'] is TimesStruct
        ? snapshotData['times']
        : TimesStruct.maybeFromMap(snapshotData['times']);
    _position = snapshotData['position'] is PositionStruct
        ? snapshotData['position']
        : PositionStruct.maybeFromMap(snapshotData['position']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('serviceOpportunities');

  static Stream<ServiceOpportunitiesRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => ServiceOpportunitiesRecord.fromSnapshot(s));

  static Future<ServiceOpportunitiesRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => ServiceOpportunitiesRecord.fromSnapshot(s));

  static ServiceOpportunitiesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ServiceOpportunitiesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ServiceOpportunitiesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ServiceOpportunitiesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ServiceOpportunitiesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ServiceOpportunitiesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createServiceOpportunitiesRecordData({
  DocumentReference? id,
  InfoRegistroStruct? dataConductor,
  DireccionesStruct? servicioInfo,
  double? precioBase,
  TimesStruct? times,
  PositionStruct? position,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'id': id,
      'data_conductor': InfoRegistroStruct().toMap(),
      'servicio_info': DireccionesStruct().toMap(),
      'precio_base': precioBase,
      'times': TimesStruct().toMap(),
      'position': PositionStruct().toMap(),
    }.withoutNulls,
  );

  // Handle nested data for "data_conductor" field.
  addInfoRegistroStructData(firestoreData, dataConductor, 'data_conductor');

  // Handle nested data for "servicio_info" field.
  addDireccionesStructData(firestoreData, servicioInfo, 'servicio_info');

  // Handle nested data for "times" field.
  addTimesStructData(firestoreData, times, 'times');

  // Handle nested data for "position" field.
  addPositionStructData(firestoreData, position, 'position');

  return firestoreData;
}

class ServiceOpportunitiesRecordDocumentEquality
    implements Equality<ServiceOpportunitiesRecord> {
  const ServiceOpportunitiesRecordDocumentEquality();

  @override
  bool equals(ServiceOpportunitiesRecord? e1, ServiceOpportunitiesRecord? e2) {
    return e1?.id == e2?.id &&
        e1?.dataConductor == e2?.dataConductor &&
        e1?.servicioInfo == e2?.servicioInfo &&
        e1?.precioBase == e2?.precioBase &&
        e1?.times == e2?.times &&
        e1?.position == e2?.position;
  }

  @override
  int hash(ServiceOpportunitiesRecord? e) => const ListEquality().hash([
        e?.id,
        e?.dataConductor,
        e?.servicioInfo,
        e?.precioBase,
        e?.times,
        e?.position
      ]);

  @override
  bool isValidKey(Object? o) => o is ServiceOpportunitiesRecord;
}
