import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SolicitudRecargasRecord extends FirestoreRecord {
  SolicitudRecargasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "valor" field.
  double? _valor;
  double get valor => _valor ?? 0.0;
  bool hasValor() => _valor != null;

  // "cuenta" field.
  CuentaStruct? _cuenta;
  CuentaStruct get cuenta => _cuenta ?? CuentaStruct();
  bool hasCuenta() => _cuenta != null;

  // "comprobante" field.
  String? _comprobante;
  String get comprobante => _comprobante ?? '';
  bool hasComprobante() => _comprobante != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "infoUsuario" field.
  InfoRegistroStruct? _infoUsuario;
  InfoRegistroStruct get infoUsuario => _infoUsuario ?? InfoRegistroStruct();
  bool hasInfoUsuario() => _infoUsuario != null;

  // "idusuario" field.
  DocumentReference? _idusuario;
  DocumentReference? get idusuario => _idusuario;
  bool hasIdusuario() => _idusuario != null;

  void _initializeFields() {
    _valor = castToType<double>(snapshotData['valor']);
    _cuenta = snapshotData['cuenta'] is CuentaStruct
        ? snapshotData['cuenta']
        : CuentaStruct.maybeFromMap(snapshotData['cuenta']);
    _comprobante = snapshotData['comprobante'] as String?;
    _fecha = snapshotData['fecha'] as DateTime?;
    _infoUsuario = snapshotData['infoUsuario'] is InfoRegistroStruct
        ? snapshotData['infoUsuario']
        : InfoRegistroStruct.maybeFromMap(snapshotData['infoUsuario']);
    _idusuario = snapshotData['idusuario'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('solicitud_recargas');

  static Stream<SolicitudRecargasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SolicitudRecargasRecord.fromSnapshot(s));

  static Future<SolicitudRecargasRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => SolicitudRecargasRecord.fromSnapshot(s));

  static SolicitudRecargasRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SolicitudRecargasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SolicitudRecargasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SolicitudRecargasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SolicitudRecargasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SolicitudRecargasRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSolicitudRecargasRecordData({
  double? valor,
  CuentaStruct? cuenta,
  String? comprobante,
  DateTime? fecha,
  InfoRegistroStruct? infoUsuario,
  DocumentReference? idusuario,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'valor': valor,
      'cuenta': CuentaStruct().toMap(),
      'comprobante': comprobante,
      'fecha': fecha,
      'infoUsuario': InfoRegistroStruct().toMap(),
      'idusuario': idusuario,
    }.withoutNulls,
  );

  // Handle nested data for "cuenta" field.
  addCuentaStructData(firestoreData, cuenta, 'cuenta');

  // Handle nested data for "infoUsuario" field.
  addInfoRegistroStructData(firestoreData, infoUsuario, 'infoUsuario');

  return firestoreData;
}

class SolicitudRecargasRecordDocumentEquality
    implements Equality<SolicitudRecargasRecord> {
  const SolicitudRecargasRecordDocumentEquality();

  @override
  bool equals(SolicitudRecargasRecord? e1, SolicitudRecargasRecord? e2) {
    return e1?.valor == e2?.valor &&
        e1?.cuenta == e2?.cuenta &&
        e1?.comprobante == e2?.comprobante &&
        e1?.fecha == e2?.fecha &&
        e1?.infoUsuario == e2?.infoUsuario &&
        e1?.idusuario == e2?.idusuario;
  }

  @override
  int hash(SolicitudRecargasRecord? e) => const ListEquality().hash([
        e?.valor,
        e?.cuenta,
        e?.comprobante,
        e?.fecha,
        e?.infoUsuario,
        e?.idusuario
      ]);

  @override
  bool isValidKey(Object? o) => o is SolicitudRecargasRecord;
}
