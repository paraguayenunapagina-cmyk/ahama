import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CalificacionesRecord extends FirestoreRecord {
  CalificacionesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "data" field.
  CalificacionesStruct? _data;
  CalificacionesStruct get data => _data ?? CalificacionesStruct();
  bool hasData() => _data != null;

  void _initializeFields() {
    _data = snapshotData['data'] is CalificacionesStruct
        ? snapshotData['data']
        : CalificacionesStruct.maybeFromMap(snapshotData['data']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('calificaciones');

  static Stream<CalificacionesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CalificacionesRecord.fromSnapshot(s));

  static Future<CalificacionesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CalificacionesRecord.fromSnapshot(s));

  static CalificacionesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CalificacionesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CalificacionesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CalificacionesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CalificacionesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CalificacionesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCalificacionesRecordData({
  CalificacionesStruct? data,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'data': CalificacionesStruct().toMap(),
    }.withoutNulls,
  );

  // Handle nested data for "data" field.
  addCalificacionesStructData(firestoreData, data, 'data');

  return firestoreData;
}

class CalificacionesRecordDocumentEquality
    implements Equality<CalificacionesRecord> {
  const CalificacionesRecordDocumentEquality();

  @override
  bool equals(CalificacionesRecord? e1, CalificacionesRecord? e2) {
    return e1?.data == e2?.data;
  }

  @override
  int hash(CalificacionesRecord? e) => const ListEquality().hash([e?.data]);

  @override
  bool isValidKey(Object? o) => o is CalificacionesRecord;
}
