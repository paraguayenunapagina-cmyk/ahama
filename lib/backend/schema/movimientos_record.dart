import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MovimientosRecord extends FirestoreRecord {
  MovimientosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "valor" field.
  double? _valor;
  double get valor => _valor ?? 0.0;
  bool hasValor() => _valor != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "idusuario" field.
  DocumentReference? _idusuario;
  DocumentReference? get idusuario => _idusuario;
  bool hasIdusuario() => _idusuario != null;

  // "tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  bool hasTipo() => _tipo != null;

  void _initializeFields() {
    _valor = castToType<double>(snapshotData['valor']);
    _fecha = snapshotData['fecha'] as DateTime?;
    _idusuario = snapshotData['idusuario'] as DocumentReference?;
    _tipo = snapshotData['tipo'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('movimientos');

  static Stream<MovimientosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MovimientosRecord.fromSnapshot(s));

  static Future<MovimientosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MovimientosRecord.fromSnapshot(s));

  static MovimientosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MovimientosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MovimientosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MovimientosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MovimientosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MovimientosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMovimientosRecordData({
  double? valor,
  DateTime? fecha,
  DocumentReference? idusuario,
  String? tipo,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'valor': valor,
      'fecha': fecha,
      'idusuario': idusuario,
      'tipo': tipo,
    }.withoutNulls,
  );

  return firestoreData;
}

class MovimientosRecordDocumentEquality implements Equality<MovimientosRecord> {
  const MovimientosRecordDocumentEquality();

  @override
  bool equals(MovimientosRecord? e1, MovimientosRecord? e2) {
    return e1?.valor == e2?.valor &&
        e1?.fecha == e2?.fecha &&
        e1?.idusuario == e2?.idusuario &&
        e1?.tipo == e2?.tipo;
  }

  @override
  int hash(MovimientosRecord? e) =>
      const ListEquality().hash([e?.valor, e?.fecha, e?.idusuario, e?.tipo]);

  @override
  bool isValidKey(Object? o) => o is MovimientosRecord;
}
