import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ZonasRecord extends FirestoreRecord {
  ZonasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "coordenadas" field.
  List<LatLng>? _coordenadas;
  List<LatLng> get coordenadas => _coordenadas ?? const [];
  bool hasCoordenadas() => _coordenadas != null;

  // "tarifas" field.
  List<TarifaStruct>? _tarifas;
  List<TarifaStruct> get tarifas => _tarifas ?? const [];
  bool hasTarifas() => _tarifas != null;

  // "registro" field.
  DateTime? _registro;
  DateTime? get registro => _registro;
  bool hasRegistro() => _registro != null;

  // "tarifasPaqueteria" field.
  TarifasPaqueteriaStruct? _tarifasPaqueteria;
  TarifasPaqueteriaStruct get tarifasPaqueteria =>
      _tarifasPaqueteria ?? TarifasPaqueteriaStruct();
  bool hasTarifasPaqueteria() => _tarifasPaqueteria != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _coordenadas = getDataList(snapshotData['coordenadas']);
    _tarifas = getStructList(
      snapshotData['tarifas'],
      TarifaStruct.fromMap,
    );
    _registro = snapshotData['registro'] as DateTime?;
    _tarifasPaqueteria =
        snapshotData['tarifasPaqueteria'] is TarifasPaqueteriaStruct
            ? snapshotData['tarifasPaqueteria']
            : TarifasPaqueteriaStruct.maybeFromMap(
                snapshotData['tarifasPaqueteria']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('zonas');

  static Stream<ZonasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ZonasRecord.fromSnapshot(s));

  static Future<ZonasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ZonasRecord.fromSnapshot(s));

  static ZonasRecord fromSnapshot(DocumentSnapshot snapshot) => ZonasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ZonasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ZonasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ZonasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ZonasRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createZonasRecordData({
  String? nombre,
  DateTime? registro,
  TarifasPaqueteriaStruct? tarifasPaqueteria,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'registro': registro,
      'tarifasPaqueteria': TarifasPaqueteriaStruct().toMap(),
    }.withoutNulls,
  );

  // Handle nested data for "tarifasPaqueteria" field.
  addTarifasPaqueteriaStructData(
      firestoreData, tarifasPaqueteria, 'tarifasPaqueteria');

  return firestoreData;
}

class ZonasRecordDocumentEquality implements Equality<ZonasRecord> {
  const ZonasRecordDocumentEquality();

  @override
  bool equals(ZonasRecord? e1, ZonasRecord? e2) {
    const listEquality = ListEquality();
    return e1?.nombre == e2?.nombre &&
        listEquality.equals(e1?.coordenadas, e2?.coordenadas) &&
        listEquality.equals(e1?.tarifas, e2?.tarifas) &&
        e1?.registro == e2?.registro &&
        e1?.tarifasPaqueteria == e2?.tarifasPaqueteria;
  }

  @override
  int hash(ZonasRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.coordenadas,
        e?.tarifas,
        e?.registro,
        e?.tarifasPaqueteria
      ]);

  @override
  bool isValidKey(Object? o) => o is ZonasRecord;
}
