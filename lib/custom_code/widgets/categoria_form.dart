// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;

class CategoriaForm extends StatefulWidget {
  final dynamic categoria;
  final int? index;
  final Function()? onSave;
  final double width;
  final double height;
  final Color buttonColor;
  final String languageCode;

  const CategoriaForm({
    Key? key,
    required this.categoria,
    this.index,
    this.onSave,
    required this.width,
    required this.height,
    this.buttonColor = Colors.blue,
    this.languageCode = 'es',
  }) : super(key: key);

  @override
  _CategoriaFormState createState() => _CategoriaFormState();
}

class _CategoriaFormState extends State<CategoriaForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nombreController;
  late TextEditingController _nombreInglesController;
  dynamic _imageFile;
  String? _imageUrl;
  bool _isLoading = false;
  final ImagePicker _picker = ImagePicker();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  bool _hasChanges = false;
  bool _imageChanged = false;
  Map<String, dynamic>? _originalData;

  // ====== TRADUCCIONES ====== //
  String get _titleText =>
      widget.languageCode == 'en' ? 'Category Photo' : 'Foto de la categoría';
  String get _selectImageText =>
      widget.languageCode == 'en' ? 'Select Image' : 'Seleccionar imagen';
  String get _nameEsText =>
      widget.languageCode == 'en' ? 'Name (Spanish)' : 'Nombre en español';
  String get _nameEnText =>
      widget.languageCode == 'en' ? 'Name (English)' : 'Nombre en inglés';
  String get _saveButtonText {
    if (widget.categoria == null) {
      return widget.languageCode == 'en'
          ? 'Save Category'
          : 'Guardar categoría';
    } else {
      return _hasChanges
          ? (widget.languageCode == 'en' ? 'Save Changes' : 'Guardar cambios')
          : (widget.languageCode == 'en'
              ? 'Save Category'
              : 'Guardar categoría');
    }
  }

  String get _noChangesText => widget.languageCode == 'en'
      ? 'No changes detected'
      : 'No se detectaron cambios';
  String get _saveSuccessText => widget.languageCode == 'en'
      ? 'Category saved successfully!'
      : '¡Categoría guardada!';
  String get _imageRequiredText =>
      widget.languageCode == 'en' ? 'Select an image' : 'Selecciona una imagen';
  String get _nameRequiredText =>
      widget.languageCode == 'en' ? 'Enter the name' : 'Ingresa el nombre';
  String get _nameEnRequiredText => widget.languageCode == 'en'
      ? 'Enter the English name'
      : 'Ingresa el nombre en inglés';

  @override
  void initState() {
    super.initState();
    final categoriaData = _convertToMap(widget.categoria);
    _nombreController =
        TextEditingController(text: categoriaData['nombre'] ?? '');
    _nombreInglesController =
        TextEditingController(text: categoriaData['nombre_ingles'] ?? '');
    _imageUrl = categoriaData['src'];
    _originalData = {
      'nombre': _nombreController.text,
      'nombre_ingles': _nombreInglesController.text,
      'src': _imageUrl,
    };
  }

  Map<String, dynamic> _convertToMap(dynamic categoria) {
    if (categoria == null) return {};
    if (categoria is Map<String, dynamic>) return categoria;
    try {
      return categoria.toMap();
    } catch (e) {
      return {};
    }
  }

  Future<void> _pickImage() async {
    try {
      final XFile? pickedFile =
          await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        if (kIsWeb) {
          final bytes = await pickedFile.readAsBytes();
          _imageFile = bytes;
        } else {
          _imageFile = File(pickedFile.path);
        }
        setState(() {
          _imageChanged = true;
          _hasChanges = true;
          _imageUrl = null;
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    }
  }

  Future<String?> _uploadImageToStorage() async {
    if (!_imageChanged || _imageFile == null) return _imageUrl;
    try {
      final user = _auth.currentUser;
      if (user == null) throw Exception('User not authenticated');
      final storageRef = FirebaseStorage.instance.ref(
          'users/${user.uid}/uploads/categoria_${DateTime.now().millisecondsSinceEpoch}.jpg');
      if (kIsWeb) {
        await storageRef.putData(_imageFile as Uint8List);
      } else {
        await storageRef.putFile(_imageFile as File);
      }
      return await storageRef.getDownloadURL();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
      return null;
    }
  }

  Future<void> _checkForChanges() async {
    final currentData = {
      'nombre': _nombreController.text,
      'nombre_ingles': _nombreInglesController.text,
      'src': _imageUrl,
    };
    _hasChanges = !_mapsEqual(_originalData!, currentData) || _imageChanged;
  }

  bool _mapsEqual(Map<String, dynamic> a, Map<String, dynamic> b) {
    return a['nombre'] == b['nombre'] &&
        a['nombre_ingles'] == b['nombre_ingles'] &&
        a['src'] == b['src'];
  }

  Future<void> saveCategory() async {
    if (!_formKey.currentState!.validate()) return;
    await _checkForChanges();
    if (!_hasChanges && widget.categoria != null) {
      widget.onSave?.call();
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(_noChangesText)));
      return;
    }

    setState(() => _isLoading = true);
    try {
      final String? imageUrl = await _uploadImageToStorage();
      final finalImageUrl = imageUrl ?? _imageUrl;
      if (finalImageUrl == null && widget.categoria == null) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(_imageRequiredText)));
        return;
      }

      final categoriaData = {
        'src': finalImageUrl,
        'nombre': _nombreController.text.trim(),
        'nombre_ingles': _nombreInglesController.text.trim(),
        'id': widget.categoria != null
            ? _convertToMap(widget.categoria)['id'] ?? const Uuid().v4()
            : const Uuid().v4(),
        'estado': true,
      };

      final firestore = FirebaseFirestore.instance;
      final categoriasRef = firestore.collection('categorias').limit(1);
      final querySnapshot = await categoriasRef.get();

      if (querySnapshot.docs.isEmpty) {
        await firestore.collection('categorias').add({
          'registradas': [categoriaData]
        });
      } else {
        final doc = querySnapshot.docs.first;
        final data = doc.data() as Map<String, dynamic>;
        final regs = List<dynamic>.from(data['registradas'] ?? []);
        if (widget.categoria == null) {
          await doc.reference.update({
            'registradas': FieldValue.arrayUnion([categoriaData])
          });
        } else if (widget.index != null && widget.index! < regs.length) {
          regs[widget.index!] = categoriaData;
          await doc.reference.update({'registradas': regs});
        }
      }

      widget.onSave?.call();
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(_saveSuccessText)));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: ${e.toString()}')));
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color backgroundColor =
        isDarkMode ? const Color(0xFF141414) : Colors.white;
    final Color textColor =
        isDarkMode ? const Color(0xFFCCCCCC) : Colors.black87;
    final Color titleColor =
        isDarkMode ? const Color(0xFFF9F9F9) : Colors.black87;
    final Color borderColor =
        isDarkMode ? const Color(0xFF444444) : Colors.grey;

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                _titleText,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(color: titleColor),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color:
                        isDarkMode ? const Color(0xFF2A2A2A) : Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: borderColor),
                  ),
                  child: _imageFile != null
                      ? kIsWeb
                          ? Image.memory(_imageFile as Uint8List,
                              fit: BoxFit.cover)
                          : Image.file(_imageFile as File, fit: BoxFit.cover)
                      : _imageUrl != null
                          ? Image.network(_imageUrl!, fit: BoxFit.cover)
                          : Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_a_photo,
                                      size: 40, color: textColor),
                                  const SizedBox(height: 8),
                                  Text(_selectImageText,
                                      style: TextStyle(color: textColor)),
                                ],
                              ),
                            ),
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _nombreController,
                decoration: InputDecoration(
                  labelText: _nameEsText,
                  labelStyle: TextStyle(color: textColor),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: borderColor)),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: borderColor)),
                  filled: true,
                  fillColor:
                      isDarkMode ? const Color(0xFF2A2A2A) : Colors.white,
                ),
                style: TextStyle(color: textColor),
                onChanged: (value) => _hasChanges = true,
                validator: (value) =>
                    value == null || value.isEmpty ? _nameRequiredText : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nombreInglesController,
                decoration: InputDecoration(
                  labelText: _nameEnText,
                  labelStyle: TextStyle(color: textColor),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: borderColor)),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: borderColor)),
                  filled: true,
                  fillColor:
                      isDarkMode ? const Color(0xFF2A2A2A) : Colors.white,
                ),
                style: TextStyle(color: textColor),
                onChanged: (value) => _hasChanges = true,
                validator: (value) =>
                    value == null || value.isEmpty ? _nameEnRequiredText : null,
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : saveCategory,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.buttonColor,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  child: _isLoading
                      ? const CircularProgressIndicator()
                      : Text(_saveButtonText,
                          style: const TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
