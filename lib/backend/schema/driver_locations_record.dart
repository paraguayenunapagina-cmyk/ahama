import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DriverLocationsRecord extends FirestoreRecord {
  DriverLocationsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "position" field.
  PositionStruct? _position;
  PositionStruct get position => _position ?? PositionStruct();
  bool hasPosition() => _position != null;

  // "categoria" field.
  String? _categoria;
  String get categoria => _categoria ?? '';
  bool hasCategoria() => _categoria != null;

  // "lastUpdated" field.
  DateTime? _lastUpdated;
  DateTime? get lastUpdated => _lastUpdated;
  bool hasLastUpdated() => _lastUpdated != null;

  // "idDriver" field.
  DocumentReference? _idDriver;
  DocumentReference? get idDriver => _idDriver;
  bool hasIdDriver() => _idDriver != null;

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "fotoVehiculo" field.
  String? _fotoVehiculo;
  String get fotoVehiculo => _fotoVehiculo ?? '';
  bool hasFotoVehiculo() => _fotoVehiculo != null;

  // "paqueteria" field.
  bool? _paqueteria;
  bool get paqueteria => _paqueteria ?? false;
  bool hasPaqueteria() => _paqueteria != null;

  void _initializeFields() {
    _position = snapshotData['position'] is PositionStruct
        ? snapshotData['position']
        : PositionStruct.maybeFromMap(snapshotData['position']);
    _categoria = snapshotData['categoria'] as String?;
    _lastUpdated = snapshotData['lastUpdated'] as DateTime?;
    _idDriver = snapshotData['idDriver'] as DocumentReference?;
    _nombre = snapshotData['nombre'] as String?;
    _fotoVehiculo = snapshotData['fotoVehiculo'] as String?;
    _paqueteria = snapshotData['paqueteria'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('driverLocations');

  static Stream<DriverLocationsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DriverLocationsRecord.fromSnapshot(s));

  static Future<DriverLocationsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DriverLocationsRecord.fromSnapshot(s));

  static DriverLocationsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DriverLocationsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DriverLocationsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DriverLocationsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DriverLocationsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DriverLocationsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDriverLocationsRecordData({
  PositionStruct? position,
  String? categoria,
  DateTime? lastUpdated,
  DocumentReference? idDriver,
  String? nombre,
  String? fotoVehiculo,
  bool? paqueteria,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'position': PositionStruct().toMap(),
      'categoria': categoria,
      'lastUpdated': lastUpdated,
      'idDriver': idDriver,
      'nombre': nombre,
      'fotoVehiculo': fotoVehiculo,
      'paqueteria': paqueteria,
    }.withoutNulls,
  );

  // Handle nested data for "position" field.
  addPositionStructData(firestoreData, position, 'position');

  return firestoreData;
}

class DriverLocationsRecordDocumentEquality
    implements Equality<DriverLocationsRecord> {
  const DriverLocationsRecordDocumentEquality();

  @override
  bool equals(DriverLocationsRecord? e1, DriverLocationsRecord? e2) {
    return e1?.position == e2?.position &&
        e1?.categoria == e2?.categoria &&
        e1?.lastUpdated == e2?.lastUpdated &&
        e1?.idDriver == e2?.idDriver &&
        e1?.nombre == e2?.nombre &&
        e1?.fotoVehiculo == e2?.fotoVehiculo &&
        e1?.paqueteria == e2?.paqueteria;
  }

  @override
  int hash(DriverLocationsRecord? e) => const ListEquality().hash([
        e?.position,
        e?.categoria,
        e?.lastUpdated,
        e?.idDriver,
        e?.nombre,
        e?.fotoVehiculo,
        e?.paqueteria
      ]);

  @override
  bool isValidKey(Object? o) => o is DriverLocationsRecord;
}
