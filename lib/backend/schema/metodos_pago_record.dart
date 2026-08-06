import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MetodosPagoRecord extends FirestoreRecord {
  MetodosPagoRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "data" field.
  List<MetodosStruct>? _data;
  List<MetodosStruct> get data => _data ?? const [];
  bool hasData() => _data != null;

  void _initializeFields() {
    _data = getStructList(
      snapshotData['data'],
      MetodosStruct.fromMap,
    );
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('metodos_pago');

  static Stream<MetodosPagoRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MetodosPagoRecord.fromSnapshot(s));

  static Future<MetodosPagoRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MetodosPagoRecord.fromSnapshot(s));

  static MetodosPagoRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MetodosPagoRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MetodosPagoRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MetodosPagoRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MetodosPagoRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MetodosPagoRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMetodosPagoRecordData() {
  final firestoreData = mapToFirestore(
    <String, dynamic>{}.withoutNulls,
  );

  return firestoreData;
}

class MetodosPagoRecordDocumentEquality implements Equality<MetodosPagoRecord> {
  const MetodosPagoRecordDocumentEquality();

  @override
  bool equals(MetodosPagoRecord? e1, MetodosPagoRecord? e2) {
    const listEquality = ListEquality();
    return listEquality.equals(e1?.data, e2?.data);
  }

  @override
  int hash(MetodosPagoRecord? e) => const ListEquality().hash([e?.data]);

  @override
  bool isValidKey(Object? o) => o is MetodosPagoRecord;
}
