import 'package:flutter/material.dart';
import 'flutter_flow/request_manager.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/api_requests/api_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      if (prefs.containsKey('ff_infoRegistro')) {
        try {
          final serializedData = prefs.getString('ff_infoRegistro') ?? '{}';
          _infoRegistro = InfoRegistroStruct.fromSerializableMap(
              jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _lenguaje = prefs.getString('ff_lenguaje') ?? _lenguaje;
    });
    _safeInit(() {
      _apagadoPantalla =
          prefs.getBool('ff_apagadoPantalla') ?? _apagadoPantalla;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  List<LatLng> _coords = [];
  List<LatLng> get coords => _coords;
  set coords(List<LatLng> value) {
    _coords = value;
  }

  void addToCoords(LatLng value) {
    coords.add(value);
  }

  void removeFromCoords(LatLng value) {
    coords.remove(value);
  }

  void removeAtIndexFromCoords(int index) {
    coords.removeAt(index);
  }

  void updateCoordsAtIndex(
    int index,
    LatLng Function(LatLng) updateFn,
  ) {
    coords[index] = updateFn(_coords[index]);
  }

  void insertAtIndexInCoords(int index, LatLng value) {
    coords.insert(index, value);
  }

  TelefonoStruct _telefono = TelefonoStruct.fromSerializableMap(jsonDecode(
      '{\"bandera\":\"https://flagcdn.com/w80/co.png\",\"lada\":\"+57\",\"pais\":\"Colombia\"}'));
  TelefonoStruct get telefono => _telefono;
  set telefono(TelefonoStruct value) {
    _telefono = value;
  }

  void updateTelefonoStruct(Function(TelefonoStruct) updateFn) {
    updateFn(_telefono);
  }

  DireccionesStruct _direcciones = DireccionesStruct();
  DireccionesStruct get direcciones => _direcciones;
  set direcciones(DireccionesStruct value) {
    _direcciones = value;
  }

  void updateDireccionesStruct(Function(DireccionesStruct) updateFn) {
    updateFn(_direcciones);
  }

  String _sessionToken = '';
  String get sessionToken => _sessionToken;
  set sessionToken(String value) {
    _sessionToken = value;
  }

  InfoRegistroStruct _infoRegistro = InfoRegistroStruct();
  InfoRegistroStruct get infoRegistro => _infoRegistro;
  set infoRegistro(InfoRegistroStruct value) {
    _infoRegistro = value;
    prefs.setString('ff_infoRegistro', value.serialize());
  }

  void updateInfoRegistroStruct(Function(InfoRegistroStruct) updateFn) {
    updateFn(_infoRegistro);
    prefs.setString('ff_infoRegistro', _infoRegistro.serialize());
  }

  String _lenguaje = '';
  String get lenguaje => _lenguaje;
  set lenguaje(String value) {
    _lenguaje = value;
    prefs.setString('ff_lenguaje', value);
  }

  String _metodoPagoRecarga = '';
  String get metodoPagoRecarga => _metodoPagoRecarga;
  set metodoPagoRecarga(String value) {
    _metodoPagoRecarga = value;
  }

  bool _apagadoPantalla = false;
  bool get apagadoPantalla => _apagadoPantalla;
  set apagadoPantalla(bool value) {
    _apagadoPantalla = value;
    prefs.setBool('ff_apagadoPantalla', value);
  }

  String _accountSTwilio = '';
  String get accountSTwilio => _accountSTwilio;
  set accountSTwilio(String value) {
    _accountSTwilio = value;
  }

  String _serviceSidTwilio = '';
  String get serviceSidTwilio => _serviceSidTwilio;
  set serviceSidTwilio(String value) {
    _serviceSidTwilio = value;
  }

  DateTime? _FiltroFechaInicio;
  DateTime? get FiltroFechaInicio => _FiltroFechaInicio;
  set FiltroFechaInicio(DateTime? value) {
    _FiltroFechaInicio = value;
  }

  DateTime? _FiltroFechaFin;
  DateTime? get FiltroFechaFin => _FiltroFechaFin;
  set FiltroFechaFin(DateTime? value) {
    _FiltroFechaFin = value;
  }

  final _categoriasInicioManager =
      StreamRequestManager<List<CategoriasRecord>>();
  Stream<List<CategoriasRecord>> categoriasInicio({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<CategoriasRecord>> Function() requestFn,
  }) =>
      _categoriasInicioManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCategoriasInicioCache() => _categoriasInicioManager.clear();
  void clearCategoriasInicioCacheKey(String? uniqueKey) =>
      _categoriasInicioManager.clearRequest(uniqueKey);

  final _servicioManager = StreamRequestManager<ServiciosRecord>();
  Stream<ServiciosRecord> servicio({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<ServiciosRecord> Function() requestFn,
  }) =>
      _servicioManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearServicioCache() => _servicioManager.clear();
  void clearServicioCacheKey(String? uniqueKey) =>
      _servicioManager.clearRequest(uniqueKey);

  final _zonasManager = StreamRequestManager<List<ZonasRecord>>();
  Stream<List<ZonasRecord>> zonas({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<ZonasRecord>> Function() requestFn,
  }) =>
      _zonasManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearZonasCache() => _zonasManager.clear();
  void clearZonasCacheKey(String? uniqueKey) =>
      _zonasManager.clearRequest(uniqueKey);

  final _serviciosHistorialManager =
      StreamRequestManager<List<ServiciosHistorialRecord>>();
  Stream<List<ServiciosHistorialRecord>> serviciosHistorial({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<ServiciosHistorialRecord>> Function() requestFn,
  }) =>
      _serviciosHistorialManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearServiciosHistorialCache() => _serviciosHistorialManager.clear();
  void clearServiciosHistorialCacheKey(String? uniqueKey) =>
      _serviciosHistorialManager.clearRequest(uniqueKey);

  final _movimientosManager = StreamRequestManager<List<MovimientosRecord>>();
  Stream<List<MovimientosRecord>> movimientos({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<MovimientosRecord>> Function() requestFn,
  }) =>
      _movimientosManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearMovimientosCache() => _movimientosManager.clear();
  void clearMovimientosCacheKey(String? uniqueKey) =>
      _movimientosManager.clearRequest(uniqueKey);

  final _detalleUsuarioManager = StreamRequestManager<UsersRecord>();
  Stream<UsersRecord> detalleUsuario({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<UsersRecord> Function() requestFn,
  }) =>
      _detalleUsuarioManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearDetalleUsuarioCache() => _detalleUsuarioManager.clear();
  void clearDetalleUsuarioCacheKey(String? uniqueKey) =>
      _detalleUsuarioManager.clearRequest(uniqueKey);

  final _serviciosHistorialAdminManager =
      StreamRequestManager<List<ServiciosHistorialRecord>>();
  Stream<List<ServiciosHistorialRecord>> serviciosHistorialAdmin({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<ServiciosHistorialRecord>> Function() requestFn,
  }) =>
      _serviciosHistorialAdminManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearServiciosHistorialAdminCache() =>
      _serviciosHistorialAdminManager.clear();
  void clearServiciosHistorialAdminCacheKey(String? uniqueKey) =>
      _serviciosHistorialAdminManager.clearRequest(uniqueKey);

  final _movimientosAdminManager =
      StreamRequestManager<List<MovimientosRecord>>();
  Stream<List<MovimientosRecord>> movimientosAdmin({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<MovimientosRecord>> Function() requestFn,
  }) =>
      _movimientosAdminManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearMovimientosAdminCache() => _movimientosAdminManager.clear();
  void clearMovimientosAdminCacheKey(String? uniqueKey) =>
      _movimientosAdminManager.clearRequest(uniqueKey);
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
