import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BuzonRecord extends FirestoreRecord {
  BuzonRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "idusuario" field.
  DocumentReference? _idusuario;
  DocumentReference? get idusuario => _idusuario;
  bool hasIdusuario() => _idusuario != null;

  // "mensaje" field.
  String? _mensaje;
  String get mensaje => _mensaje ?? '';
  bool hasMensaje() => _mensaje != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "modo" field.
  String? _modo;
  String get modo => _modo ?? '';
  bool hasModo() => _modo != null;

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "correo" field.
  String? _correo;
  String get correo => _correo ?? '';
  bool hasCorreo() => _correo != null;

  // "telefono" field.
  String? _telefono;
  String get telefono => _telefono ?? '';
  bool hasTelefono() => _telefono != null;

  void _initializeFields() {
    _idusuario = snapshotData['idusuario'] as DocumentReference?;
    _mensaje = snapshotData['mensaje'] as String?;
    _fecha = snapshotData['fecha'] as DateTime?;
    _modo = snapshotData['modo'] as String?;
    _nombre = snapshotData['nombre'] as String?;
    _correo = snapshotData['correo'] as String?;
    _telefono = snapshotData['telefono'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('buzon');

  static Stream<BuzonRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => BuzonRecord.fromSnapshot(s));

  static Future<BuzonRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => BuzonRecord.fromSnapshot(s));

  static BuzonRecord fromSnapshot(DocumentSnapshot snapshot) => BuzonRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static BuzonRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      BuzonRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'BuzonRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is BuzonRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createBuzonRecordData({
  DocumentReference? idusuario,
  String? mensaje,
  DateTime? fecha,
  String? modo,
  String? nombre,
  String? correo,
  String? telefono,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'idusuario': idusuario,
      'mensaje': mensaje,
      'fecha': fecha,
      'modo': modo,
      'nombre': nombre,
      'correo': correo,
      'telefono': telefono,
    }.withoutNulls,
  );

  return firestoreData;
}

class BuzonRecordDocumentEquality implements Equality<BuzonRecord> {
  const BuzonRecordDocumentEquality();

  @override
  bool equals(BuzonRecord? e1, BuzonRecord? e2) {
    return e1?.idusuario == e2?.idusuario &&
        e1?.mensaje == e2?.mensaje &&
        e1?.fecha == e2?.fecha &&
        e1?.modo == e2?.modo &&
        e1?.nombre == e2?.nombre &&
        e1?.correo == e2?.correo &&
        e1?.telefono == e2?.telefono;
  }

  @override
  int hash(BuzonRecord? e) => const ListEquality().hash([
        e?.idusuario,
        e?.mensaje,
        e?.fecha,
        e?.modo,
        e?.nombre,
        e?.correo,
        e?.telefono
      ]);

  @override
  bool isValidKey(Object? o) => o is BuzonRecord;
}
