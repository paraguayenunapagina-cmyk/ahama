import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CuentasPagosAdminRecord extends FirestoreRecord {
  CuentasPagosAdminRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "cuenta" field.
  List<CuentaStruct>? _cuenta;
  List<CuentaStruct> get cuenta => _cuenta ?? const [];
  bool hasCuenta() => _cuenta != null;

  void _initializeFields() {
    _cuenta = getStructList(
      snapshotData['cuenta'],
      CuentaStruct.fromMap,
    );
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('cuentas_pagos_admin');

  static Stream<CuentasPagosAdminRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CuentasPagosAdminRecord.fromSnapshot(s));

  static Future<CuentasPagosAdminRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => CuentasPagosAdminRecord.fromSnapshot(s));

  static CuentasPagosAdminRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CuentasPagosAdminRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CuentasPagosAdminRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CuentasPagosAdminRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CuentasPagosAdminRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CuentasPagosAdminRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCuentasPagosAdminRecordData() {
  final firestoreData = mapToFirestore(
    <String, dynamic>{}.withoutNulls,
  );

  return firestoreData;
}

class CuentasPagosAdminRecordDocumentEquality
    implements Equality<CuentasPagosAdminRecord> {
  const CuentasPagosAdminRecordDocumentEquality();

  @override
  bool equals(CuentasPagosAdminRecord? e1, CuentasPagosAdminRecord? e2) {
    const listEquality = ListEquality();
    return listEquality.equals(e1?.cuenta, e2?.cuenta);
  }

  @override
  int hash(CuentasPagosAdminRecord? e) =>
      const ListEquality().hash([e?.cuenta]);

  @override
  bool isValidKey(Object? o) => o is CuentasPagosAdminRecord;
}
