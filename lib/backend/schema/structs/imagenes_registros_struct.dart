// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ImagenesRegistrosStruct extends FFFirebaseStruct {
  ImagenesRegistrosStruct({
    String? portada,
    String? logo,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _portada = portada,
        _logo = logo,
        super(firestoreUtilData);

  // "portada" field.
  String? _portada;
  String get portada => _portada ?? '';
  set portada(String? val) => _portada = val;

  bool hasPortada() => _portada != null;

  // "logo" field.
  String? _logo;
  String get logo => _logo ?? '';
  set logo(String? val) => _logo = val;

  bool hasLogo() => _logo != null;

  static ImagenesRegistrosStruct fromMap(Map<String, dynamic> data) =>
      ImagenesRegistrosStruct(
        portada: data['portada'] as String?,
        logo: data['logo'] as String?,
      );

  static ImagenesRegistrosStruct? maybeFromMap(dynamic data) => data is Map
      ? ImagenesRegistrosStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'portada': _portada,
        'logo': _logo,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'portada': serializeParam(
          _portada,
          ParamType.String,
        ),
        'logo': serializeParam(
          _logo,
          ParamType.String,
        ),
      }.withoutNulls;

  static ImagenesRegistrosStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      ImagenesRegistrosStruct(
        portada: deserializeParam(
          data['portada'],
          ParamType.String,
          false,
        ),
        logo: deserializeParam(
          data['logo'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ImagenesRegistrosStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ImagenesRegistrosStruct &&
        portada == other.portada &&
        logo == other.logo;
  }

  @override
  int get hashCode => const ListEquality().hash([portada, logo]);
}

ImagenesRegistrosStruct createImagenesRegistrosStruct({
  String? portada,
  String? logo,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ImagenesRegistrosStruct(
      portada: portada,
      logo: logo,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ImagenesRegistrosStruct? updateImagenesRegistrosStruct(
  ImagenesRegistrosStruct? imagenesRegistros, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    imagenesRegistros
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addImagenesRegistrosStructData(
  Map<String, dynamic> firestoreData,
  ImagenesRegistrosStruct? imagenesRegistros,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (imagenesRegistros == null) {
    return;
  }
  if (imagenesRegistros.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && imagenesRegistros.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final imagenesRegistrosData =
      getImagenesRegistrosFirestoreData(imagenesRegistros, forFieldValue);
  final nestedData =
      imagenesRegistrosData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = imagenesRegistros.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getImagenesRegistrosFirestoreData(
  ImagenesRegistrosStruct? imagenesRegistros, [
  bool forFieldValue = false,
]) {
  if (imagenesRegistros == null) {
    return {};
  }
  final firestoreData = mapToFirestore(imagenesRegistros.toMap());

  // Add any Firestore field values
  mapToFirestore(imagenesRegistros.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getImagenesRegistrosListFirestoreData(
  List<ImagenesRegistrosStruct>? imagenesRegistross,
) =>
    imagenesRegistross
        ?.map((e) => getImagenesRegistrosFirestoreData(e, true))
        .toList() ??
    [];
