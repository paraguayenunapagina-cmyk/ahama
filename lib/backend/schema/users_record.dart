import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "date_of_birth" field.
  DateTime? _dateOfBirth;
  DateTime? get dateOfBirth => _dateOfBirth;
  bool hasDateOfBirth() => _dateOfBirth != null;

  // "gender" field.
  String? _gender;
  String get gender => _gender ?? '';
  bool hasGender() => _gender != null;

  // "balance" field.
  double? _balance;
  double get balance => _balance ?? 0.0;
  bool hasBalance() => _balance != null;

  // "referral_code" field.
  String? _referralCode;
  String get referralCode => _referralCode ?? '';
  bool hasReferralCode() => _referralCode != null;

  // "role" field.
  String? _role;
  String get role => _role ?? '';
  bool hasRole() => _role != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "lastName" field.
  String? _lastName;
  String get lastName => _lastName ?? '';
  bool hasLastName() => _lastName != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "telefono" field.
  TelefonoStruct? _telefono;
  TelefonoStruct get telefono => _telefono ?? TelefonoStruct();
  bool hasTelefono() => _telefono != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "infoConductor" field.
  InfoRegistroStruct? _infoConductor;
  InfoRegistroStruct get infoConductor =>
      _infoConductor ?? InfoRegistroStruct();
  bool hasInfoConductor() => _infoConductor != null;

  // "fcm_token" field.
  String? _fcmToken;
  String get fcmToken => _fcmToken ?? '';
  bool hasFcmToken() => _fcmToken != null;

  // "calificacion" field.
  CalificacionStruct? _calificacion;
  CalificacionStruct get calificacion => _calificacion ?? CalificacionStruct();
  bool hasCalificacion() => _calificacion != null;

  // "contactos" field.
  List<ContactosEmergenciaStruct>? _contactos;
  List<ContactosEmergenciaStruct> get contactos => _contactos ?? const [];
  bool hasContactos() => _contactos != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _dateOfBirth = snapshotData['date_of_birth'] as DateTime?;
    _gender = snapshotData['gender'] as String?;
    _balance = castToType<double>(snapshotData['balance']);
    _referralCode = snapshotData['referral_code'] as String?;
    _role = snapshotData['role'] as String?;
    _uid = snapshotData['uid'] as String?;
    _lastName = snapshotData['lastName'] as String?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _telefono = snapshotData['telefono'] is TelefonoStruct
        ? snapshotData['telefono']
        : TelefonoStruct.maybeFromMap(snapshotData['telefono']);
    _estado = snapshotData['estado'] as String?;
    _infoConductor = snapshotData['infoConductor'] is InfoRegistroStruct
        ? snapshotData['infoConductor']
        : InfoRegistroStruct.maybeFromMap(snapshotData['infoConductor']);
    _fcmToken = snapshotData['fcm_token'] as String?;
    _calificacion = snapshotData['calificacion'] is CalificacionStruct
        ? snapshotData['calificacion']
        : CalificacionStruct.maybeFromMap(snapshotData['calificacion']);
    _contactos = getStructList(
      snapshotData['contactos'],
      ContactosEmergenciaStruct.fromMap,
    );
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  DateTime? createdTime,
  DateTime? dateOfBirth,
  String? gender,
  double? balance,
  String? referralCode,
  String? role,
  String? uid,
  String? lastName,
  String? phoneNumber,
  TelefonoStruct? telefono,
  String? estado,
  InfoRegistroStruct? infoConductor,
  String? fcmToken,
  CalificacionStruct? calificacion,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'created_time': createdTime,
      'date_of_birth': dateOfBirth,
      'gender': gender,
      'balance': balance,
      'referral_code': referralCode,
      'role': role,
      'uid': uid,
      'lastName': lastName,
      'phone_number': phoneNumber,
      'telefono': TelefonoStruct().toMap(),
      'estado': estado,
      'infoConductor': InfoRegistroStruct().toMap(),
      'fcm_token': fcmToken,
      'calificacion': CalificacionStruct().toMap(),
    }.withoutNulls,
  );

  // Handle nested data for "telefono" field.
  addTelefonoStructData(firestoreData, telefono, 'telefono');

  // Handle nested data for "infoConductor" field.
  addInfoRegistroStructData(firestoreData, infoConductor, 'infoConductor');

  // Handle nested data for "calificacion" field.
  addCalificacionStructData(firestoreData, calificacion, 'calificacion');

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.createdTime == e2?.createdTime &&
        e1?.dateOfBirth == e2?.dateOfBirth &&
        e1?.gender == e2?.gender &&
        e1?.balance == e2?.balance &&
        e1?.referralCode == e2?.referralCode &&
        e1?.role == e2?.role &&
        e1?.uid == e2?.uid &&
        e1?.lastName == e2?.lastName &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.telefono == e2?.telefono &&
        e1?.estado == e2?.estado &&
        e1?.infoConductor == e2?.infoConductor &&
        e1?.fcmToken == e2?.fcmToken &&
        e1?.calificacion == e2?.calificacion &&
        listEquality.equals(e1?.contactos, e2?.contactos);
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.createdTime,
        e?.dateOfBirth,
        e?.gender,
        e?.balance,
        e?.referralCode,
        e?.role,
        e?.uid,
        e?.lastName,
        e?.phoneNumber,
        e?.telefono,
        e?.estado,
        e?.infoConductor,
        e?.fcmToken,
        e?.calificacion,
        e?.contactos
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
