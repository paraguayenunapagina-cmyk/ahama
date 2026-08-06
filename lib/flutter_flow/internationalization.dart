import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['es', 'en'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? esText = '',
    String? enText = '',
  }) =>
      [esText, enText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // PantallaDeInicio
  {
    'fgwntdr0': {
      'es': 'Viaja a donde quieras',
      'en': 'Travel wherever you want',
    },
    'gtz8x1sf': {
      'es': 'Tú colocas el precio de tu viaje y nosotros nos encargamos',
      'en': 'You set the price of your trip and we\'ll take care of it.',
    },
    'axbv7vlq': {
      'es': 'Gana dinero extra',
      'en': 'Earn extra money',
    },
    'b5ur6lxc': {
      'es': 'Trabaja como conductor cuando quieras\ny gana en tu tiempo libre',
      'en': 'Work as a driver whenever you want\nand earn in your free time',
    },
    'zoffq1r6': {
      'es': 'Continuar con correo',
      'en': 'Continue with mail',
    },
    '6v0zf4a9': {
      'es': 'Continuar con Google',
      'en': 'Continue with Google',
    },
    'm5hb46fm': {
      'es': 'Ingresa tu correo electrónico\nde acceso',
      'en': 'Enter your login email address',
    },
    'f25zlgau': {
      'es': 'Correo electrónico',
      'en': 'Email',
    },
    'gwmwjb2j': {
      'es': 'Contraseña',
      'en': 'Password',
    },
    'ee4j47lm': {
      'es': 'Registrar cuenta',
      'en': 'Register account',
    },
    '7aesb8h8': {
      'es': 'Olvide mi clave',
      'en': 'I forgot my password',
    },
    'pzlabmc9': {
      'es': 'Ingresa un correo electrónico',
      'en': '',
    },
    'pe9t7r0r': {
      'es': 'Mínimo 6 caracteres',
      'en': '',
    },
    '9zinu2lm': {
      'es': 'Ingresa un correo válido',
      'en': '',
    },
    'p0kqy1ot': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'ms8ycrlq': {
      'es': 'Ingresa una contraseña válida',
      'en': '',
    },
    'j0fn1gat': {
      'es': 'Al menos 6 caracteres',
      'en': '',
    },
    '98gge1dl': {
      'es': 'Al menos 6 caracteres',
      'en': '',
    },
    'tcrlu5h2': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'pmhbn1ji': {
      'es': 'Iniciar sesión',
      'en': 'Login',
    },
    'i2opj2u9': {
      'es': 'Home',
      'en': '',
    },
  },
  // paginaInicio
  {
    'kdo9396m': {
      'es': 'Continuar',
      'en': 'Continue',
    },
    'jay2jog8': {
      'es': 'Historial de solicitudes',
      'en': 'Request history',
    },
    '82dwcz7c': {
      'es': 'Paquetería',
      'en': 'Parcel delivery',
    },
    'ce7ebpth': {
      'es': 'Contactos de emergencia',
      'en': 'Security',
    },
    'h4nhx3gw': {
      'es': 'Buzón de sugerencias',
      'en': 'Suggestion box',
    },
    'vw52m6w8': {
      'es': 'Configuración',
      'en': 'Configuration',
    },
    'md0xex3b': {
      'es': 'Soporte',
      'en': 'Support',
    },
    'r07lc2qw': {
      'es': 'Modo conductor',
      'en': 'Driver mode',
    },
    'z74py1zm': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // redirigir
  {
    'opcoa0vd': {
      'es': 'Home',
      'en': '',
    },
  },
  // registro
  {
    '57q2crq6': {
      'es': 'Registrar cuenta',
      'en': 'Register account',
    },
    'se3rtko9': {
      'es': '',
      'en': '',
    },
    '1pqnuihf': {
      'es': ' de 13 items',
      'en': 'of 13 items',
    },
    'mtwdc912': {
      'es': 'Hello World',
      'en': 'Hello World',
    },
    'bnh74ic4': {
      'es': 'Información personal',
      'en': 'Personal information',
    },
    '0sctnhra': {
      'es': 'Haz clic para ingresar la información',
      'en': 'Click to enter information',
    },
    '3yoo384a': {
      'es': 'Información del vehículo',
      'en': 'Vehicle information',
    },
    'r5x4kxes': {
      'es': 'Haz clic para ingresar la información',
      'en': 'Click to enter information',
    },
    'vtmm5mns': {
      'es': 'Cédula de ciudadania',
      'en': 'Citizenship card',
    },
    'vw46xs1m': {
      'es': 'Por ambos lados',
      'en': 'On both sides',
    },
    'vxzw7whs': {
      'es': 'Licencia de conducir',
      'en': 'Driver license',
    },
    'fosuu7ct': {
      'es': 'Por ambos lados',
      'en': 'On both sides',
    },
    '2mz3iqti': {
      'es': 'SOAT - Póliza de seguro',
      'en': 'SOAT - Insurance Policy',
    },
    'uvhkcw1u': {
      'es': 'Haz clic para subir el documento',
      'en': 'Click to upload the document',
    },
    'put2brqi': {
      'es': 'Tarjeta de propiedad',
      'en': 'Property card',
    },
    'gd409m0i': {
      'es': 'Haz clic para subir el documento',
      'en': 'Click to upload the document',
    },
    'lu6jr0n6': {
      'es': 'Foto del vehículo',
      'en': 'Photo of the vehicle',
    },
    '3ms7ngjp': {
      'es': 'Haz clic para subir la foto',
      'en': 'Click to upload the photo',
    },
    'xbmnao11': {
      'es': 'Continuar',
      'en': 'Continue',
    },
    'llvajgb3': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // desconectado
  {
    'ulw65kpp': {
      'es': 'Estás desconectado',
      'en': 'You are offline',
    },
    'vprq9dyz': {
      'es': 'Conectarme',
      'en': 'Connect',
    },
    '5sisdkv4': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // conectado
  {
    'mgo9zwby': {
      'es': 'Home',
      'en': '',
    },
  },
  // oportunidad
  {
    'qal4bjjf': {
      'es': 'Tipo de envío',
      'en': 'Shipping type',
    },
    '8jjwfxll': {
      'es': 'Fotos del paquete',
      'en': 'Package photos',
    },
    '0inlv2v9': {
      'es': 'Nota del cliente',
      'en': 'Customer note',
    },
    '94wtfpy5': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // detalleTomado
  {
    '759733cs': {
      'es': 'Tipo de envío',
      'en': 'Shipping type',
    },
    '2r62dsng': {
      'es': 'Fotos del paquete',
      'en': 'Package photos',
    },
    'qwm3o6hd': {
      'es': 'Nota del cliente',
      'en': 'Customer note',
    },
    'x7wkco0a': {
      'es': 'Home',
      'en': '',
    },
  },
  // esperandoServicio
  {
    '5i4qir81': {
      'es': 'Cancelar solicitud',
      'en': 'Cancel request',
    },
    'dzlucatu': {
      'es': 'Home',
      'en': '',
    },
  },
  // detalleServicio
  {
    'a3jf9xlv': {
      'es': 'Contactar',
      'en': 'Contact',
    },
    'hih2r4rx': {
      'es': 'Seguridad',
      'en': 'Security',
    },
    'r4agnqam': {
      'es': 'Pago',
      'en': 'Pay',
    },
    'ojwyej09': {
      'es': 'Tipo de envío',
      'en': 'Shipping type',
    },
    '67zp0c6s': {
      'es': 'Fotos del paquete',
      'en': 'Package photos',
    },
    '5orzg03y': {
      'es': 'Nota del cliente',
      'en': 'Customer note',
    },
    'oqzq6vx7': {
      'es': 'Home',
      'en': '',
    },
  },
  // historialPasajero
  {
    'pap3wzn2': {
      'es': 'Home',
      'en': '',
    },
  },
  // conductores
  {
    '94gloiuo': {
      'es': 'Buscar conductor',
      'en': 'Find a driver',
    },
    'a8z3qahk': {
      'es': 'activo',
      'en': 'active',
    },
    '9wscobjp': {
      'es': 'pendiente',
      'en': 'pending',
    },
    'rom1ezvp': {
      'es': 'suspendido',
      'en': 'suspended',
    },
    'gqdjllhi': {
      'es': 'Todo',
      'en': 'All',
    },
    '821vz2fv': {
      'es': 'Todo',
      'en': 'All',
    },
    'gh6ago1a': {
      'es': 'Todo',
      'en': 'All',
    },
    '7pc8yqav': {
      'es': 'Filtrar',
      'en': 'Filter',
    },
    'xygwsrb2': {
      'es': 'Search...',
      'en': '',
    },
    'puassjm0': {
      'es': 'activo',
      'en': 'active',
    },
    'vpiiw0ep': {
      'es': 'pendiente',
      'en': 'pending',
    },
    'sajno097': {
      'es': 'suspendido',
      'en': 'suspended',
    },
    'giqc2ddb': {
      'es': 'Todo',
      'en': 'All',
    },
    'vfs16lcm': {
      'es': 'Buscar conductor',
      'en': 'Find a driver',
    },
    '14l35ct0': {
      'es': 'Conductor',
      'en': 'Driver',
    },
    's99dy5gg': {
      'es': 'Registro',
      'en': 'Record',
    },
    '6k36ezdh': {
      'es': 'Estado',
      'en': 'State',
    },
    'fzgolxgp': {
      'es': 'Teléfono',
      'en': 'Phone',
    },
    'o0argv7n': {
      'es': 'Acción',
      'en': 'Action',
    },
    '18w3m9o1': {
      'es': 'Home',
      'en': '',
    },
  },
  // serviciosEnCurso
  {
    '7zfdeq4s': {
      'es': 'Conductor',
      'en': 'Driver',
    },
    'om26zaxm': {
      'es': 'Emergencia',
      'en': 'Emergency',
    },
    'ufszq005': {
      'es': 'Estado',
      'en': 'State',
    },
    '5ke56d8f': {
      'es': 'Fecha',
      'en': 'Date',
    },
    '22a4dp2u': {
      'es': 'Acción',
      'en': 'Action',
    },
    'f8n26lt9': {
      'es': 'Home',
      'en': '',
    },
  },
  // listazonas
  {
    'cgdso0sm': {
      'es': 'Crear zona',
      'en': 'Create zone',
    },
    'a31gbwsh': {
      'es': 'Nombre zona',
      'en': 'Zone name',
    },
    '7cneoe0j': {
      'es': 'Registro',
      'en': 'Record',
    },
    'k3qj5alw': {
      'es': 'Polígonos',
      'en': 'Polygons',
    },
    'j0fnvn02': {
      'es': 'Acción',
      'en': 'Action',
    },
    'nj4zwvfq': {
      'es': 'Home',
      'en': '',
    },
  },
  // historialServicios
  {
    'ad8x4dud': {
      'es': 'Home',
      'en': '',
    },
  },
  // movimientos
  {
    'y5pp1elg': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // sharetrip
  {
    '2y1j6sga': {
      'es': 'Nota del cliente',
      'en': 'Customer note',
    },
    'hvugw8w9': {
      'es': 'Home',
      'en': '',
    },
  },
  // cartera
  {
    '5wkztt5h': {
      'es': 'Saldo',
      'en': 'Balance',
    },
    'xn6udkp9': {
      'es':
          'Este es tu saldo total actual que sera descontado siempre que realices un servicio y se concluya de manera exitosa por la aplicación',
      'en': '',
    },
    '1a1puwdi': {
      'es': 'Recargar',
      'en': 'Recharge',
    },
    'brhso6to': {
      'es': 'Historial de pagos',
      'en': 'Payment history',
    },
    'h3p1din9': {
      'es': 'Solicitudes por paquetería',
      'en': 'Requests by parcel',
    },
    'mg6rz8f2': {
      'es': 'Mostrar en la lista de solicitudes',
      'en': 'Show in the list of requests',
    },
    '14bere4r': {
      'es': 'Transacciones',
      'en': 'Transactions',
    },
    'dwlqtr0w': {
      'es': 'Ver todo',
      'en': 'See all',
    },
    'jox6ufho': {
      'es': 'Recargar',
      'en': 'Recharge',
    },
    '2citu1sy': {
      'es': 'Ingresa el valor a recargar',
      'en': 'Enter the amount to recharge',
    },
    'szzepd05': {
      'es': 'Mínimo 2 números',
      'en': 'Minimum 2 numbers',
    },
    'ish7tikr': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'pe2gnpuk': {
      'es': 'Completar',
      'en': 'Complete',
    },
    '8xaooo7o': {
      'es': 'Selecciona una cuenta para transferir',
      'en': 'Select an account to transfer',
    },
    'nwgk6yh0': {
      'es': 'Continuar',
      'en': 'Continue',
    },
    '2u8e5h9j': {
      'es': 'Home',
      'en': '',
    },
  },
  // configs
  {
    'd2jolsk3': {
      'es': 'Configuraciones',
      'en': 'Settings',
    },
    'zl7sf0wk': {
      'es': 'Cambiar número de teléfono',
      'en': 'Change phone number',
    },
    'pbj50xle': {
      'es': 'No apagar pantalla',
      'en': 'Do not turn off the screen',
    },
    'qa2nluc9': {
      'es': 'Idioma de la aplicación',
      'en': 'Change phone number',
    },
    'hm80isuk': {
      'es': 'Modo nocturno',
      'en': 'Night mode',
    },
    '9gif9x06': {
      'es': 'Cerrar sesión',
      'en': 'Log out',
    },
    '53z0w1hr': {
      'es': 'Eliminar mi cuenta',
      'en': 'Delete my account',
    },
    'p5yuxvvu': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // contactosEmergencia
  {
    'hl9lemqt': {
      'es': 'Contactos de emergencia',
      'en': 'Emergency contacts',
    },
    'yxz0vws8': {
      'es':
          'Nos comunicaremos con estas personas en caso de emergencia si no podemos localizarte.',
      'en':
          'We will contact these people in case of emergency if we cannot reach you.',
    },
    'wf3kmou4': {
      'es': 'Agregar contacto de emergencia',
      'en': 'Add emergency contact',
    },
    '4bd6bxko': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // solicitarFlete
  {
    'pdd6ddeo': {
      'es': 'Solicitar envío',
      'en': 'Request shipping',
    },
    'bmjwdheu': {
      'es': 'Tipo de envío',
      'en': 'Shipping type',
    },
    'j0goc87s': {
      'es': 'Imágenes del paquete',
      'en': 'Package images',
    },
    'hjp34j5q': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // perfilCuenta
  {
    'e1n32c1h': {
      'es': ' Editar mi foto de perfil',
      'en': 'Edit my profile picture',
    },
    'nck66qop': {
      'es': 'Nombre',
      'en': 'Name',
    },
    '8msovf6d': {
      'es': 'Apellido',
      'en': 'Last name',
    },
    't779roew': {
      'es': 'Marca y modelo',
      'en': 'Brand and model',
    },
    'kovirzt0': {
      'es': 'Placa del vehículo',
      'en': 'Vehicle license plate',
    },
    '09yfsofy': {
      'es': 'Categoría de vehículo',
      'en': 'Vehicle category',
    },
    'dmw8vdxy': {
      'es': 'Número de teléfono',
      'en': 'Phone number',
    },
    '90pei89z': {
      'es': 'Mi ID único',
      'en': 'My unique ID',
    },
    'gb75s9ob': {
      'es': 'Correo electrónico',
      'en': 'Email',
    },
    'iw570wzu': {
      'es': 'Cambiar contraseña',
      'en': 'Change password',
    },
    'uwyavptc': {
      'es': 'Documentos registrados',
      'en': 'Registered documents',
    },
    'rtojbym8': {
      'es': 'Documento de identidad (frontal)',
      'en': 'Identity document (front)',
    },
    'kgqtcnh2': {
      'es': 'Documento de identidad (reverso)',
      'en': 'Identity document (back)',
    },
    'dcp6ds3d': {
      'es': 'Licencia de conducción (frontal)',
      'en': 'Driver\'s license (front)',
    },
    'cbx4ss8y': {
      'es': 'Licencia de conducción (reverso)',
      'en': 'Driver\'s license (back)',
    },
    '8s2uh8w2': {
      'es': 'Documento póliza de seguro',
      'en': 'Insurance policy document',
    },
    '8h9hxugq': {
      'es': 'Tarjeta propiedad del vehículo',
      'en': 'Vehicle ownership card',
    },
    'mkzr2gsq': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // finalizado
  {
    'rhuxfop7': {
      'es': 'Este viaje ya a finalizado',
      'en': 'This trip has already ended',
    },
    'idcad11f': {
      'es': 'No hay información para mostrar',
      'en': 'There is no information to display',
    },
    'iz6awiod': {
      'es': 'Home',
      'en': '',
    },
  },
  // pasajeros
  {
    '54zlh84k': {
      'es': 'Buscar pasajero',
      'en': 'Search for passenger',
    },
    'nfwugrgp': {
      'es': 'activo',
      'en': 'active',
    },
    'hl7godyf': {
      'es': 'suspendido',
      'en': 'suspended',
    },
    '43kiwmnz': {
      'es': 'Todo',
      'en': 'All',
    },
    '2vckigry': {
      'es': 'Todo',
      'en': 'All',
    },
    'vf0d20op': {
      'es': 'Todo',
      'en': 'All',
    },
    'i2krgiz7': {
      'es': 'Filtrar',
      'en': 'Filter',
    },
    'x1jwqlq6': {
      'es': 'Search...',
      'en': '',
    },
    'kgq9h12c': {
      'es': 'activo',
      'en': 'active',
    },
    'lyw1x9ud': {
      'es': 'suspendido',
      'en': 'suspended',
    },
    't23c5hy1': {
      'es': 'Todo',
      'en': 'All',
    },
    'xy000ure': {
      'es': 'Buscar pasajero',
      'en': 'Search for passenger',
    },
    't6mohaov': {
      'es': 'Pasajero',
      'en': 'Passenger',
    },
    'wku51bab': {
      'es': 'Registro',
      'en': 'Record',
    },
    'ngwbffg9': {
      'es': 'Estado',
      'en': 'State',
    },
    '9yayi27x': {
      'es': 'Teléfono',
      'en': 'Phone',
    },
    'u8dffdin': {
      'es': 'Acción',
      'en': 'Action',
    },
    'y60ujuh1': {
      'es': 'Home',
      'en': '',
    },
  },
  // terminados
  {
    'ra3j9nw6': {
      'es': 'Cliente',
      'en': 'Customer',
    },
    'k07djos5': {
      'es': 'Distancia',
      'en': 'Distance',
    },
    '6lyex4vz': {
      'es': 'Tipo',
      'en': 'State',
    },
    'qunrn7fa': {
      'es': 'Estado',
      'en': 'State',
    },
    'dftotxbq': {
      'es': 'Fecha',
      'en': 'Date',
    },
    'xjlvtmdy': {
      'es': 'Acción',
      'en': 'Action',
    },
    'zmo65xjw': {
      'es': 'Home',
      'en': '',
    },
  },
  // buzonSugerencias
  {
    'v78qu0wm': {
      'es': 'Buzón de sugerencias',
      'en': 'Suggestion box',
    },
    'w56zrirn': {
      'es': 'Nombre',
      'en': 'Name',
    },
    'n2jjt1u6': {
      'es': 'Modo',
      'en': 'Mode',
    },
    'hr2k34fx': {
      'es': 'Teléfono',
      'en': 'Phone',
    },
    'n40asz9y': {
      'es': 'Fecha',
      'en': 'Date',
    },
    '5oqgs811': {
      'es': 'Acción',
      'en': 'Action',
    },
    'xmoln3zt': {
      'es': 'Home',
      'en': '',
    },
  },
  // categorias
  {
    'zxaqw885': {
      'es': 'Categorías',
      'en': 'Categories',
    },
    'qm8co2v6': {
      'es': 'Crear categoría',
      'en': 'Create category',
    },
    'l0vw8ugh': {
      'es': 'Conductor',
      'en': 'Driver',
    },
    'dburp2pl': {
      'es': 'Estado',
      'en': 'Status',
    },
    'r4dtge54': {
      'es': 'Estado',
      'en': 'State',
    },
    '9n2lz9xt': {
      'es': 'Acción',
      'en': 'Action',
    },
    'ht7ju41x': {
      'es': 'Home',
      'en': '',
    },
  },
  // mapa
  {
    'zc9k0b9x': {
      'es': 'Mapa conductores',
      'en': 'Drivers map',
    },
    'rsvkaleq': {
      'es': 'Home',
      'en': '',
    },
  },
  // cuentasBanco
  {
    'ouef560u': {
      'es': 'Cuentas bancarias',
      'en': 'Bank accounts',
    },
    'v93xtmsu': {
      'es': 'Registrar cuenta',
      'en': 'Register account',
    },
    'a2jyg0id': {
      'es': 'Titular',
      'en': 'Holder',
    },
    '159bfhj6': {
      'es': 'Nombre banco',
      'en': 'Bank name',
    },
    'u4dkfmfp': {
      'es': 'Número cuenta',
      'en': 'Account number',
    },
    'g8njamtt': {
      'es': 'Tipo cuenta',
      'en': 'Account type',
    },
    'c5vm6xdb': {
      'es': 'ID titular',
      'en': 'Holder ID',
    },
    '1opwymk7': {
      'es': 'Acción',
      'en': 'Action',
    },
    '8yf4g69s': {
      'es': 'Home',
      'en': '',
    },
  },
  // solicitudRecargas
  {
    'ezbuet4r': {
      'es': 'Solicitud recargas',
      'en': 'Refill request',
    },
    'ae8ohkte': {
      'es': 'Nombre',
      'en': 'Name',
    },
    'mnt5swyy': {
      'es': 'Apellido',
      'en': 'Last name',
    },
    'eutk18bm': {
      'es': 'Perfil',
      'en': 'Profile',
    },
    's4xg9e01': {
      'es': 'Fecha',
      'en': 'Date',
    },
    '980h06hu': {
      'es': 'Monto',
      'en': 'Amount',
    },
    '0e5bot6z': {
      'es': 'Acción',
      'en': 'Action',
    },
    'kfh43jpz': {
      'es': 'Home',
      'en': '',
    },
  },
  // estadisticas
  {
    's2w2ei1b': {
      'es': 'Estadisticas',
      'en': 'Statistics',
    },
    'okd28a00': {
      'es': 'Total en recargas',
      'en': 'Total in refills',
    },
    'boxokl1w': {
      'es': 'Total en comisiones',
      'en': 'Total in commissions',
    },
    'eli5xcf9': {
      'es': 'Total recargas rechazadas',
      'en': 'Total rejected recharges',
    },
    '645z8f20': {
      'es': 'Fecha',
      'en': 'Date',
    },
    'piv63kpd': {
      'es': 'Tipo transacción',
      'en': 'Transaction type',
    },
    'ecbqmx0c': {
      'es': 'Monto',
      'en': 'Amount',
    },
    '3cis4b7u': {
      'es': 'Work Type',
      'en': '',
    },
    'w7rwpa1b': {
      'es': 'Fecha',
      'en': 'Date',
    },
    'nqtqtjls': {
      'es': 'Contract Amount',
      'en': '',
    },
    'yoftcfwc': {
      'es': 'Monto',
      'en': 'Amount',
    },
    'jfy5qy8v': {
      'es': 'Tipo',
      'en': 'Guy',
    },
    'wx6euxxn': {
      'es': 'Design Work',
      'en': '',
    },
    'bzskhszw': {
      'es': '\$2,100',
      'en': '',
    },
    '5zin16rx': {
      'es': 'Design Work',
      'en': '',
    },
    'xf0sn4yv': {
      'es': 'Randy Peterson',
      'en': '',
    },
    '31e2iwuj': {
      'es': 'Business Name',
      'en': '',
    },
    '13i94plm': {
      'es': '\$2,100',
      'en': '',
    },
    '49kvxfji': {
      'es': 'Paid',
      'en': '',
    },
    'tadgkp1c': {
      'es': 'Design Work',
      'en': '',
    },
    'zbr5tb9e': {
      'es': 'Randy Peterson',
      'en': '',
    },
    'agepgn4s': {
      'es': 'Business Name',
      'en': '',
    },
    'l3m2a5zz': {
      'es': '\$2,100',
      'en': '',
    },
    'dhlhysgr': {
      'es': 'Paid',
      'en': '',
    },
    '7wj6m10k': {
      'es': 'Design Work',
      'en': '',
    },
    'a2jb54s8': {
      'es': 'Randy Peterson',
      'en': '',
    },
    'gj68y6xm': {
      'es': 'Business Name',
      'en': '',
    },
    '04yvpl7j': {
      'es': '\$2,100',
      'en': '',
    },
    'xfvybhn7': {
      'es': 'Paid',
      'en': '',
    },
    '60kr7uz9': {
      'es': 'Design Work',
      'en': '',
    },
    'nnenj5yh': {
      'es': 'Randy Peterson',
      'en': '',
    },
    'hysrp91f': {
      'es': 'Business Name',
      'en': '',
    },
    'pgjudzqi': {
      'es': '\$2,100',
      'en': '',
    },
    '1xt8urf5': {
      'es': 'Pending',
      'en': '',
    },
    '0ily2uid': {
      'es': 'Design Work',
      'en': '',
    },
    'sk2dphpq': {
      'es': 'Randy Peterson',
      'en': '',
    },
    'aitapcmj': {
      'es': 'Business Name',
      'en': '',
    },
    '9usbvurz': {
      'es': '\$2,100',
      'en': '',
    },
    'n6ri8z53': {
      'es': 'Pending',
      'en': '',
    },
    'j02fdeji': {
      'es': 'Design Work',
      'en': '',
    },
    'mtbnwchq': {
      'es': 'Randy Peterson',
      'en': '',
    },
    'gckjshn2': {
      'es': 'Business Name',
      'en': '',
    },
    'glotax3v': {
      'es': '\$2,100',
      'en': '',
    },
    'p261ui8z': {
      'es': 'Pending',
      'en': '',
    },
    '6oqlwrgs': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // notificaciones
  {
    '07qcytsd': {
      'es': 'Historial de notificaciones',
      'en': 'Notification history',
    },
    'nde7nqr1': {
      'es': 'Nueva notificación',
      'en': 'New notification',
    },
    '8p1awwnh': {
      'es': 'Titulo',
      'en': 'Title',
    },
    'wmma6x9e': {
      'es': 'Descripción',
      'en': 'Description',
    },
    'zgwaj67x': {
      'es': 'Estado',
      'en': 'Status',
    },
    '4s7jck6t': {
      'es': 'Destinatarios',
      'en': 'Recipients',
    },
    'sx00cie9': {
      'es': 'Acción',
      'en': 'Action',
    },
    'yhw88xcv': {
      'es': 'Home',
      'en': '',
    },
  },
  // permisoLocation
  {
    '0sixytap': {
      'es': 'Permisos de ubicación',
      'en': 'Location permissions',
    },
    'oqxzg5rx': {
      'es': 'Aceptar',
      'en': 'Accept',
    },
    '7y6oy5l5': {
      'es': 'Ahora no',
      'en': 'Not now',
    },
  },
  // crearCuenta
  {
    'owassubk': {
      'es': 'Crea tu cuenta',
      'en': 'Create your account',
    },
    'kkaor2nj': {
      'es': 'Nombre(s)',
      'en': 'Name(s)',
    },
    'en6lo8j0': {
      'es': 'Apellido(s)',
      'en': 'Last name(s)',
    },
    '2zie3mfb': {
      'es': 'Correo electrónico',
      'en': 'Email',
    },
    'kogf0u8m': {
      'es': 'Contraseña',
      'en': 'Password',
    },
    '8fccf6me': {
      'es': 'Número de teléfono',
      'en': 'Phone number',
    },
    'h7p9d7wd': {
      'es': 'Aceptar políticas y términos',
      'en': 'Accept policies and terms',
    },
    'dsuh1k0f': {
      'es': 'Ingresa tu nombre',
      'en': 'Enter your name',
    },
    'rwrff9em': {
      'es': 'Mínimo 3 caracteres',
      'en': 'Minimum 3 characters',
    },
    'j9g9nsxq': {
      'es': 'Ingresa un correo válido',
      'en': '',
    },
    'cr3gncqw': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'cs9wkaj0': {
      'es': 'Ingresa tu apellido',
      'en': 'Enter your last name',
    },
    'vk6wtz8r': {
      'es': 'Mínimo 3 caracteres',
      'en': 'Minimum 3 characters',
    },
    '1ce4g0sx': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'ypi848iq': {
      'es': 'Ingresa un correo válido',
      'en': 'Enter a valid email address',
    },
    'npmxdu39': {
      'es': 'Mínimo 6 caracteres',
      'en': 'Minimum 6 characters',
    },
    'gr2zmsvz': {
      'es': 'Ingresa un correo válido',
      'en': 'Enter a valid email address',
    },
    'nbuqmajd': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'lvcqhgjz': {
      'es': 'Ingresa una contraseña válida',
      'en': 'Enter a valid password',
    },
    '0dsqvbda': {
      'es': 'Al menos 6 caracteres',
      'en': 'At least 6 characters',
    },
    'fza6c56w': {
      'es': 'Al menos 6 caracteres',
      'en': '',
    },
    't9qtoa12': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'ujqv22e4': {
      'es': 'Ingresa tu número de teléfono',
      'en': 'Enter your phone number',
    },
    'pkcjtved': {
      'es': 'Mínimo 7 caracteres',
      'en': 'Minimum 7 characters',
    },
    '1e4x27ak': {
      'es': 'Máximo 15 caracteres',
      'en': 'Maximum 15 characters',
    },
    'l1s1raiu': {
      'es': 'Solo se permiten números',
      'en': 'Only numbers are allowed',
    },
    'pjggzehv': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'ztn0r4x4': {
      'es': 'Crear cuenta',
      'en': 'Create account',
    },
  },
  // bandera
  {
    'jw6wyr8m': {
      'es': 'Selecciona tu país',
      'en': 'Select your country',
    },
  },
  // cambiarYrecuperar
  {
    'ldz5mucw': {
      'es': 'Ingresa la información solicitada',
      'en': 'Enter the requested information',
    },
    'kon3tta8': {
      'es': 'Ingresa la información solicitada',
      'en': 'Enter the requested information',
    },
    'fr4gu36u': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    's6jzkmcn': {
      'es': 'Continuar',
      'en': 'Continue',
    },
  },
  // buscadorDireccion
  {
    '7bqwczdh': {
      'es': 'Buscar una dirección',
      'en': 'Search for an address',
    },
    'tdqfbxp6': {
      'es': 'Buscar en el mapa',
      'en': 'Search on the map',
    },
  },
  // busquedaMapa
  {
    '1o4fd4v7': {
      'es': 'Continuar',
      'en': 'Continue',
    },
  },
  // ofrecerPrecio
  {
    'gow57mf5': {
      'es': 'Ingresa una tarifa para tu viaje',
      'en': '',
    },
    'aww8tefg': {
      'es': '3 números como mínimo',
      'en': '',
    },
    'e8dzp0e8': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'bd5vfzd6': {
      'es': 'Agrega una nota al servicio (opcional)',
      'en': 'Add a note to the service (optional)',
    },
    'pzq2j1vz': {
      'es': 'Solicitar servicio',
      'en': 'Request service',
    },
  },
  // metodoPago
  {
    'zfv1n18y': {
      'es': 'Métodos de pago',
      'en': 'Payment methods',
    },
  },
  // formularios
  {
    'y364l7f3': {
      'es': 'Información personal',
      'en': 'Personal information',
    },
    'w2k6pduz': {
      'es': 'Sube una foto de perfil',
      'en': 'Upload a profile picture',
    },
    'o6wcdzmh': {
      'es': '',
      'en': '',
    },
    '9z4tc6ss': {
      'es': '',
      'en': '',
    },
    'xzp3xd0c': {
      'es': 'Continuar',
      'en': 'Continue',
    },
    'khn6t07t': {
      'es': 'Información del vehículo',
      'en': 'Vehicle information',
    },
    '2ezq3hfk': {
      'es': 'Marca',
      'en': 'Brand',
    },
    'w7689u5u': {
      'es': 'Modelo',
      'en': 'Model',
    },
    '389zpyc3': {
      'es': 'Placas',
      'en': 'Plates',
    },
    'r6ioz864': {
      'es': 'Año',
      'en': 'Year',
    },
    'cb5tpqyc': {
      'es': 'Categoría de vehículo',
      'en': 'Vehicle category',
    },
    'h9a7c98e': {
      'es': 'Ingresa la marca del vehículo',
      'en': '',
    },
    '3v4gatw4': {
      'es': 'Mínimo 3 caracteres',
      'en': '',
    },
    'st9dcx0j': {
      'es': 'Máximo 10 caracteres',
      'en': '',
    },
    'k6phlq7w': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'wq5tbvnp': {
      'es': 'Ingresa el modelo del vehículo',
      'en': '',
    },
    'd2hpzys3': {
      'es': 'Mínimo 1 caracter',
      'en': '',
    },
    'n1lxj64q': {
      'es': 'Máximo 10 caracteres',
      'en': '',
    },
    'kqs8k9xh': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    '3tt5y2lp': {
      'es': 'Ingresa las placas del vehículo',
      'en': '',
    },
    '3x9dyw8j': {
      'es': 'Mínimo 3 caracteres',
      'en': '',
    },
    'hzan58qh': {
      'es': 'Mínimo 10 caracteres',
      'en': '',
    },
    'm71wgn5u': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'e1y4lk7s': {
      'es': 'Ingresa el año del vehículo',
      'en': '',
    },
    'htevwkfy': {
      'es': 'Mínimo 4 caracteres',
      'en': '',
    },
    'gvjnmuoi': {
      'es': 'Máximo 4 caracteres',
      'en': '',
    },
    '3foy7n02': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    '65diqhga': {
      'es': 'Continuar',
      'en': 'Continue',
    },
    'asp308t8': {
      'es': 'Foto cédula (frontal)',
      'en': 'Photo ID (front)',
    },
    'tz7cws32': {
      'es': 'Foto con buena iluminación',
      'en': 'Photo with good lighting',
    },
    '6mkbq3f7': {
      'es': 'Foto cédula (anverso)',
      'en': 'Photo ID (front)',
    },
    'xngl3syn': {
      'es': 'Foto con buena iluminación',
      'en': 'Photo with good lighting',
    },
    'p5j2b0jq': {
      'es': 'Continuar',
      'en': 'Continue',
    },
    '72ahud08': {
      'es': 'Foto licencia (frontal)',
      'en': 'Photo license (front)',
    },
    'd8vdir78': {
      'es': 'Foto con buena iluminación',
      'en': 'Photo with good lighting',
    },
    'b290z9h2': {
      'es': 'Foto licencia (anverso)',
      'en': 'Photo license (front)',
    },
    'akzaiczq': {
      'es': 'Foto con buena iluminación',
      'en': 'Photo with good lighting',
    },
    'vpwmyb2m': {
      'es': 'Continuar',
      'en': 'Continue',
    },
    'ycvi96uh': {
      'es': 'Foto póliza de seguro - SOAT',
      'en': 'Photo insurance policy - SOAT',
    },
    'rc28okyf': {
      'es': 'sube la foto correcta',
      'en': 'upload the correct file',
    },
    'cnj4glcq': {
      'es': 'Continuar',
      'en': 'Continue',
    },
    'aidyzi1s': {
      'es': 'Tarjeta de propiedad',
      'en': 'Property card',
    },
    'w2u2s3ha': {
      'es': 'Enfoca bien la foto al tomarla',
      'en': 'Focus the photo well when taking it',
    },
    'c263xgt8': {
      'es': 'Continuar',
      'en': 'Continue',
    },
    'ju076wpr': {
      'es': 'Sube una foto de tu vehículo',
      'en': 'Upload a photo of your vehicle',
    },
    'wbmhb50z': {
      'es': 'Enfoca bien la foto al tomarla',
      'en': 'Focus the photo well when taking it',
    },
    'ax0e3d7l': {
      'es': 'Continuar',
      'en': 'Continue',
    },
  },
  // ofertar
  {
    '5g1tgk09': {
      'es': 'precio is required',
      'en': '',
    },
    '8clmsunr': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'wfl8l87i': {
      'es': 'Enviar oferta',
      'en': 'Submit offer',
    },
  },
  // servicioCancelado
  {
    '4orm5b2b': {
      'es': 'Servicio cancelado',
      'en': 'Service canceled',
    },
    '9fs2nkxs': {
      'es': 'Aceptar',
      'en': 'Accept',
    },
  },
  // cancelarServicio
  {
    '4r87x6ad': {
      'es': 'Cancelar servicio',
      'en': 'Cancel service',
    },
    'l1kd4nbe': {
      'es': 'Si, cancelar',
      'en': 'Yes, cancel',
    },
    'zyb0em1h': {
      'es': 'Esperare un poco más',
      'en': 'I\'ll wait a little longer',
    },
  },
  // menuOpciones
  {
    'ss7x2hec': {
      'es': 'Chatear por la aplicación',
      'en': 'Chat via the app',
    },
  },
  // chatScreen
  {
    'jse72gz7': {
      'es': 'Chat del servicio',
      'en': 'Service chat',
    },
    'v7fob8s9': {
      'es': 'Escribe un mensaje',
      'en': '',
    },
  },
  // mensajesPredeterminados
  {
    'kp0ub5i6': {
      'es': '¿Cuánto tardas?',
      'en': 'How long does it take?',
    },
    '7b49ugb6': {
      'es': '¿Dónde estás?',
      'en': 'Where are you?',
    },
    'qp288mcc': {
      'es': 'No te veo',
      'en': 'I can\'t see you',
    },
    'e6lyyus3': {
      'es': 'Hola',
      'en': 'Hello',
    },
  },
  // seguridad
  {
    'olhxoejf': {
      'es': 'Opciones de seguridad',
      'en': 'Security options',
    },
    '0t7ys8sc': {
      'es': 'Compartir viaje',
      'en': 'Share ride',
    },
    'v5638b2k': {
      'es': 'Contactar a soporte',
      'en': 'Contact support',
    },
  },
  // calificarUsuario
  {
    '509co9fv': {
      'es': 'Deja una opinión del servicio',
      'en': 'Leave a review of the service',
    },
    'tg2v1x92': {
      'es': 'Debes agregar un comentario',
      'en': 'You must add a comment',
    },
    'q27ok91a': {
      'es': 'Mínimo 4 caracteres',
      'en': 'Minimum 4 characters',
    },
    'xznmiv1u': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'vm6zp133': {
      'es': 'Continuar',
      'en': 'Continue',
    },
  },
  // calificarConductor
  {
    'zn4d7aa7': {
      'es': 'Deja una opinión del servicio',
      'en': 'Leave a review of the service',
    },
    'xejmssfh': {
      'es': 'Debes agregar un comentario',
      'en': 'You must add a comment',
    },
    'ijx34qot': {
      'es': 'Mínimo 4 caracteres',
      'en': 'Minimum 4 characters',
    },
    'a6f87313': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    '0knz8lcw': {
      'es': 'Continuar',
      'en': 'Continue',
    },
  },
  // calificaciones
  {
    '18mxqhdu': {
      'es': 'viajes',
      'en': 'trips',
    },
    'br4in8dy': {
      'es': 'En la app',
      'en': 'In the app',
    },
    '2didra3x': {
      'es': 'Calificación',
      'en': 'Qualification',
    },
    'ump49yc6': {
      'es': ' - ',
      'en': '',
    },
  },
  // cancelarViaje
  {
    'gzorirpt': {
      'es': 'Motivo de cancelación',
      'en': 'Reason for cancellation',
    },
    'b5mtepts': {
      'es': 'Selecciona una opción',
      'en': 'Select an option',
    },
    'gmom6ca8': {
      'es': 'Search...',
      'en': '',
    },
    'zzdbgbql': {
      'es': 'Cambié de planes',
      'en': 'I changed plans',
    },
    'zbg9r70f': {
      'es': 'Encontré otro medio de transporte',
      'en': 'I found another means of transportation',
    },
    'qv7aqzmx': {
      'es': 'El conductor tardó demasiado',
      'en': 'The driver took too long',
    },
    'pjyzhslw': {
      'es': 'La dirección de recogida estaba equivocada',
      'en': 'The pickup address was wrong',
    },
    '0vtaulbt': {
      'es': 'Emergencia personal',
      'en': 'Personal emergency',
    },
    'dgjcvlzw': {
      'es': 'Selecciona una opción',
      'en': 'Select an option',
    },
    'arxaq6cn': {
      'es': 'Search...',
      'en': '',
    },
    '6y3q7h9z': {
      'es': 'El pasajero no responde llamadas/mensajes',
      'en': 'The passenger does not answer calls/messages',
    },
    'pe0iadak': {
      'es': 'Ubicación de recogida inaccesible',
      'en': 'Pickup location inaccessible',
    },
    '6sgzuxt6': {
      'es': 'Ruta solicitada es insegura',
      'en': 'Requested route is unsafe',
    },
    '7dkxthwg': {
      'es': 'Solicitud de equipaje extra no pactada',
      'en': 'Request for extra baggage not agreed upon',
    },
    '85b99hq1': {
      'es': 'Problema mecánico o emergencia',
      'en': 'Mechanical problem or emergency',
    },
    '9afer66t': {
      'es': 'Confirmar',
      'en': 'Confirm',
    },
  },
  // historialDetalle
  {
    '6l8qhf1o': {
      'es': 'Tipo de envío',
      'en': 'Shipping type',
    },
    '1fb29ec9': {
      'es': 'Fotos del paquete',
      'en': 'Package photos',
    },
    'ff9h0bg7': {
      'es': 'Perfil \npasajero',
      'en': 'Passenger Profile',
    },
    'otdtkhln': {
      'es': 'Perfil\nconductor',
      'en': 'Driver profile',
    },
    'yxccxntr': {
      'es': 'Ver chat\ndel servicio',
      'en': 'See service\nchat',
    },
    '4802i1rx': {
      'es': 'Tipo de envío',
      'en': 'Shipping type',
    },
    'uwwp280g': {
      'es': 'Fotos del paquete',
      'en': 'Package photos',
    },
    '8pddrkwd': {
      'es': 'Calificación al conductor',
      'en': 'Driver rating',
    },
    '9k8cgvay': {
      'es': 'Calificación al pasajero',
      'en': 'Passenger rating',
    },
    '6dmovn0w': {
      'es': 'Comisión al conductor',
      'en': 'Commission to the driver',
    },
  },
  // navegacion
  {
    'bxo08xc7': {
      'es': 'Servicios en curso',
      'en': 'Services in progress',
    },
    'uyadm86o': {
      'es': 'Historial de servicios',
      'en': 'Service history',
    },
    'hjeseeni': {
      'es': 'Mapa conductores',
      'en': 'Drivers map',
    },
    'i2cdb9dw': {
      'es': 'Lista de conductores',
      'en': 'List of drivers',
    },
    'c9oiefe7': {
      'es': 'Lista de pasajeros',
      'en': 'Passenger list',
    },
    '6qu8ha9s': {
      'es': 'Slicitud de recargas',
      'en': 'Refill request',
    },
    'ly30abob': {
      'es': 'Zonas y poligonos',
      'en': 'Zones and polygons',
    },
    'rgyuaqye': {
      'es': 'Categorías habilitadas',
      'en': 'Enabled categories',
    },
    'j39mxzc1': {
      'es': 'Notificaciones masivas',
      'en': 'Mass notifications',
    },
    'fvmaobic': {
      'es': 'Buzon de sugerencias',
      'en': 'Suggestion box',
    },
    '6evd8iho': {
      'es': 'Cuentas para pagos',
      'en': 'Accounts for payments',
    },
    '0n1vurd3': {
      'es': 'Opciones de pago pasajero',
      'en': 'Passenger payment options',
    },
    '7ps415d6': {
      'es': 'Estadisticas',
      'en': 'Statistics',
    },
    '40p6656h': {
      'es': 'Configuraciones',
      'en': 'Settings',
    },
    'ej6oab5q': {
      'es': 'Cerrar sesión',
      'en': 'Log out',
    },
  },
  // servicioEnCurso
  {
    'vohm7dqc': {
      'es': 'Info vehículo',
      'en': 'Vehicle info',
    },
    'mz2xuqfx': {
      'es': 'Tipo de envío',
      'en': 'Shipping type',
    },
    '0i84dlrp': {
      'es': 'Fotos del paquete',
      'en': 'Package photos',
    },
    'lwnemx4c': {
      'es': 'Valor y modalidad de pago',
      'en': 'Value and payment method',
    },
    '6fv7xpqq': {
      'es': 'Direcciones',
      'en': 'Directions',
    },
  },
  // fueraDeZona
  {
    'i1zn1ii6': {
      'es': 'Zona sin servicio',
      'en': 'No service area',
    },
    '2ok7qcjl': {
      'es': 'Aceptar',
      'en': 'Accept',
    },
  },
  // noHayConductores
  {
    'dlla75gi': {
      'es': 'No hay conductores',
      'en': 'There are no drivers',
    },
    'lhi0rihr': {
      'es': 'Aceptar',
      'en': 'Accept',
    },
  },
  // movimientosCartera
  {
    '73obsjjb': {
      'es': 'Transacciones',
      'en': 'Transactions',
    },
  },
  // metodo_pago_recarga
  {
    'es10qh8d': {
      'es': 'Métodos de pago',
      'en': 'Payment methods',
    },
    '5zl6mhfi': {
      'es': 'Transferencia bancaria',
      'en': 'Bank transfer',
    },
  },
  // webview-TiloPay
  {
    'lk2xdcla': {
      'es': 'Pagar recarga',
      'en': 'Pay recharge',
    },
  },
  // pago-adminDirecto
  {
    '8i6h00zu': {
      'es': 'Nombre del titular de la cuenta',
      'en': 'Name of the account holder',
    },
    '6f05ghg1': {
      'es': 'Identidad del titular de la cuenta',
      'en': 'Identity of the account holder',
    },
    'ru4f2r7h': {
      'es': 'Número de cuenta',
      'en': 'Account number',
    },
    'q3933jhs': {
      'es': 'Tipo de cuenta',
      'en': 'Account type',
    },
    '2fx7dmln': {
      'es': 'Entidad bancaria',
      'en': 'Banking entity',
    },
    'xh8zysj9': {
      'es': 'Subir captura del pago',
      'en': 'Upload payment capture',
    },
    '0yme9pkd': {
      'es':
          'Sube una foto del pago realizado a la cuenta bancaria que seleccionaste, luego pasara a proceso de revisión',
      'en':
          'Upload a photo of the payment made to the bank account you selected, then it will go through the review process',
    },
    'ieovdhhj': {
      'es': 'Regresar',
      'en': 'Go back',
    },
    'uljv5hua': {
      'es': 'Continuar',
      'en': 'Continue',
    },
  },
  // modoNocturno
  {
    'g30s8u26': {
      'es': 'Modo oscuro',
      'en': 'Dark mode',
    },
    'lgu3t25e': {
      'es': 'Desactivado',
      'en': 'Disabled',
    },
    'hyp5xhbn': {
      'es': 'Siempre activado',
      'en': 'Always on',
    },
  },
  // EliminarCuenta
  {
    'j3gl7a73': {
      'es': '¿Quieres eliminar tu cuenta?',
      'en': 'Do you want to delete your account?',
    },
    'urjyv8bs': {
      'es': 'Se borrarán todos los datos asociados a tu cuenta',
      'en': 'All data associated with your account will be deleted.',
    },
    '90twgvv4': {
      'es': 'Eliminar',
      'en': 'Eliminate',
    },
  },
  // VerificacionTwilio
  {
    '5u0znu9j': {
      'es': 'Número de teléfono',
      'en': 'Phone number',
    },
    '7vu4c36b': {
      'es': 'Ingresar el código',
      'en': 'Enter the code',
    },
    'xdn54396': {
      'es': 'Confirmar código',
      'en': 'Confirm code',
    },
  },
  // enviarSugerencia
  {
    'd1dzvdes': {
      'es': 'Escribe aquí tu sugerencia...',
      'en': 'Write your suggestion here...',
    },
    'l0yla53l': {
      'es': 'Escribe una sugerencia',
      'en': 'Write a suggestion',
    },
    'b8i33h9v': {
      'es': 'Mínimo 10 caracteres',
      'en': 'Minimum 10 characters',
    },
    'nhbprarw': {
      'es': 'Máximo 300 caracteres',
      'en': 'Maximum 300 characters',
    },
    '09picg0k': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    '66bsl0l1': {
      'es': 'Enviar sugerencia',
      'en': 'Submit suggestion',
    },
  },
  // agregarYeditarContacto
  {
    'ouwjq9jf': {
      'es': 'Nuevo contacto',
      'en': 'New contact',
    },
    'e4s0o401': {
      'es': 'Nombre de la persona de contacto',
      'en': 'Name of contact person',
    },
    'xvg0n833': {
      'es': 'Número de teléfono',
      'en': 'Phone number',
    },
    'dpeyslya': {
      'es': 'Ingresa el nombre del contacto',
      'en': 'Enter the contact name',
    },
    'm2ip4d60': {
      'es': 'Mínimo 3 caracteres',
      'en': 'Minimum 3 characters',
    },
    'o1qf35l2': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'pa2imfvb': {
      'es': 'Ingresa un número de teléfono',
      'en': 'Enter a phone number',
    },
    'zfhrhe7x': {
      'es': 'Mínimo 6 caracteres',
      'en': 'Minimum 6 characters',
    },
    't6ufgybt': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'jo0b4jxh': {
      'es': 'Guardar',
      'en': 'Save',
    },
  },
  // notaEncomienda
  {
    '13z0rxsp': {
      'es': 'Descripción del envío',
      'en': 'Shipping description',
    },
    'obz3t1hu': {
      'es': 'Por ejemplo: caja de 150x210, y dos cajas con mercancia',
      'en': 'For example: 150x210 box, and two boxes with merchandise',
    },
    'preuzi1o': {
      'es': 'Ingresa la descripción del envío',
      'en': 'Enter the freight description',
    },
    '3cl3gs65': {
      'es': 'Mínimo 5 caracteres',
      'en': 'Minimum 5 characters',
    },
    '3q2qhp0m': {
      'es': 'Máximo 300 caracteres',
      'en': 'Maximum 300 characters',
    },
    '3g1gf3nb': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'lx6evs90': {
      'es': 'Aceptar',
      'en': 'Accept',
    },
  },
  // tiposEnvio
  {
    'akkmako6': {
      'es': 'Tipos de envío',
      'en': 'Shipping Types',
    },
    '6w3oid4l': {
      'es': 'Elige una de las opciones disponible y que más te convenga',
      'en': 'Choose one of the available options that best suits you.',
    },
  },
  // saldoInsuficiente
  {
    '0yw6dwi2': {
      'es': 'Saldo',
      'en': 'Balance',
    },
    'xzklczu2': {
      'es':
          'Este es tu saldo total actual que sera descontado siempre que realices un servicio y se concluya de manera exitosa por la aplicación',
      'en': '',
    },
  },
  // revisionORechazado
  {
    'l9x6qqy5': {
      'es': 'Estado de tu cuenta',
      'en': 'Your account status',
    },
    'fbb59ixp': {
      'es': 'Aceptar',
      'en': 'Accept',
    },
  },
  // permisoConexion
  {
    '4sfyd7fo': {
      'es': 'Permiso de conexión',
      'en': 'Connection permission',
    },
    '7qxdd2ok': {
      'es':
          'Para ofrecerte servicios cercanos en tiempo real, necesitamos acceso a tu ubicación incluso cuando la app esté en segundo plano, esto nos permite:\n\n• Mostrarte solicitudes de viaje cercanas al instante\n\n• Calcular la mejor ruta aunque no estés usando la app\n\n• Garantizar tu seguridad y la de los pasajeros',
      'en':
          'To offer you real-time nearby services, we need access to your location even when the app is in the background. This allows us to:\n\n• Show you nearby ride requests instantly\n\n• Calculate the best route even when you\'re not using the app\n\n• Ensure your safety and that of your passengers',
    },
    '3etwdxmm': {
      'es': 'Cancelar',
      'en': 'Cancel',
    },
    '0mfo7mvl': {
      'es': 'Aceptar',
      'en': 'Accept',
    },
  },
  // sideBarConductor
  {
    'jyne2znu': {
      'es': 'Historial de viajes',
      'en': 'Travel history',
    },
    'duuet7r1': {
      'es': 'Mis ganancias',
      'en': 'My earnings',
    },
    'tezq558l': {
      'es': 'Cartera',
      'en': 'Wallet',
    },
    'wh3u6e9g': {
      'es': 'Configuración',
      'en': 'Configuration',
    },
    'lsdetv91': {
      'es': 'Buzón de sugerencias',
      'en': 'Suggestion box',
    },
    'l6q699v8': {
      'es': 'Soporte',
      'en': 'Support',
    },
    'xsleu64a': {
      'es': 'Modo pasajero',
      'en': 'Passenger mode',
    },
  },
  // permisoNotifacion
  {
    'xeql6zkx': {
      'es': 'Permiso de notificación',
      'en': 'Notification permission',
    },
    '2gdh4cbj': {
      'es': 'Aceptar',
      'en': 'Accept',
    },
    'p29mlmo8': {
      'es': 'Ahora no',
      'en': 'Not now',
    },
  },
  // recargaEnCurso
  {
    '9zq1scg0': {
      'es': 'Ya tienes una recarga en proceso',
      'en': 'You already have a recharge in process',
    },
    'l1dx7vji': {
      'es': 'Solo puedes realizar una solicitud por transferencia a la vez',
      'en': 'You can only make one transfer request at a time.',
    },
    'okszoukr': {
      'es': 'Aceptar',
      'en': 'Accept',
    },
  },
  // detalleUsuario
  {
    '8pp4am6y': {
      'es': 'viajes',
      'en': 'trips',
    },
    'dqzkp3df': {
      'es': 'En la app',
      'en': 'In the app',
    },
    'awldq04z': {
      'es': 'Calificación',
      'en': 'Qualification',
    },
    'nu4jufsg': {
      'es': 'Contactos',
      'en': 'Contacts',
    },
    '41hz9ar4': {
      'es': 'Historial',
      'en': 'History',
    },
    '1csv7js8': {
      'es': 'Movimientos',
      'en': 'Movements',
    },
    'oe1hkoej': {
      'es': 'Nombre',
      'en': 'Name',
    },
    'rzfomumk': {
      'es': 'Apellido',
      'en': 'Last name',
    },
    'qr33xxxz': {
      'es': 'Correo',
      'en': 'Mail',
    },
    '3qmm51oq': {
      'es': 'Número de teléfono',
      'en': 'Phone number',
    },
    '2xveodna': {
      'es': 'Marca y modelo',
      'en': 'Brand and model',
    },
    'oo68zlom': {
      'es': 'Placa del vehículo',
      'en': 'Vehicle license plate',
    },
    'h847ra8x': {
      'es': 'Categoría de vehículo',
      'en': 'Vehicle category',
    },
    'kmy9zyst': {
      'es': 'Documentos registrados',
      'en': 'Registered documents',
    },
    'gcufnr3u': {
      'es': 'Documento de identidad (frontal)',
      'en': 'Identity document (front)',
    },
    'rss1qoyx': {
      'es': 'Documento de identidad (reverso)',
      'en': 'Identity document (back)',
    },
    'mt23qa2c': {
      'es': 'Licencia de conducción (frontal)',
      'en': 'Driver\'s license (front)',
    },
    'yxijg5p6': {
      'es': 'Licencia de conducción (reverso)',
      'en': 'Driver\'s license (back)',
    },
    '17iua119': {
      'es': 'Documento póliza de seguro',
      'en': 'Insurance policy document',
    },
    'vgex578t': {
      'es': 'Tarjeta propiedad del vehículo',
      'en': 'Vehicle ownership card',
    },
    '5k2wav1a': {
      'es': 'Contactos de emergencia',
      'en': 'Emergency contacts',
    },
    'rvyz8fcb': {
      'es': 'Historial de movimientos',
      'en': 'Movement history',
    },
  },
  // chaatTerminado
  {
    'ruuar8b6': {
      'es': 'Chat del servicio',
      'en': 'Service chat',
    },
  },
  // registrarCategoria
  {
    'ebpbo9vr': {
      'es': 'Registrar categoría',
      'en': 'Register category',
    },
  },
  // detalleRecarga
  {
    'ns6u5s1z': {
      'es': 'Detalle de la recarga',
      'en': 'Recharge detail',
    },
    'nzvbasvi': {
      'es': 'Información del movimiento',
      'en': 'Movement information',
    },
    'iy5d4k4m': {
      'es': 'Nombre:',
      'en': 'Name:',
    },
    'r1m3qf3c': {
      'es': 'Apellido:',
      'en': 'Last name:',
    },
    'ifggdn5s': {
      'es': 'Tipo de Cuenta:',
      'en': 'Account Type:',
    },
    'b9cql0q3': {
      'es': 'Número de Cuenta:',
      'en': 'Account number:',
    },
    'b3amrc8g': {
      'es': 'Banco:',
      'en': 'Bank:',
    },
    'g672k3qz': {
      'es': 'ID Titular:',
      'en': 'Holder ID:',
    },
    '0rst4dg5': {
      'es': 'Titular:',
      'en': 'Holder:',
    },
    '4mutw01i': {
      'es': 'Rechazar',
      'en': 'Decline',
    },
    '3t1vzfym': {
      'es': 'Aprobar',
      'en': 'Approve',
    },
  },
  // configuraciones
  {
    'o6tkjmcr': {
      'es': 'Modo oscuro',
      'en': 'Dark mode',
    },
    'anl75n99': {
      'es': 'Idioma principal',
      'en': 'Primary language',
    },
    'r0ew66vq': {
      'es': 'Porcentaje por servicios',
      'en': 'Percentage by services',
    },
    'njc6d1au': {
      'es': 'Número de soporte',
      'en': 'Support number',
    },
    '436con5b': {
      'es': 'Número emergencias',
      'en': 'Emergency number',
    },
    '98bibny6': {
      'es': 'Frecuencia de rastreo (metros)',
      'en': 'Tracking frequency (meters)',
    },
    'q0fwcbov': {
      'es': 'Radio de notificación conductores (Kilometros)',
      'en': 'Driver notification radius (kilometers)',
    },
    '4u8dhj3b': {
      'es': 'Radio buscador (metros)',
      'en': 'Radio seeker (meters)',
    },
    '8wnl32j7': {
      'es': 'Nombre app',
      'en': 'App name',
    },
    '55z882sc': {
      'es': 'ISO',
      'en': 'ISO',
    },
    'dsmg8ujt': {
      'es': 'Currency',
      'en': 'Currency',
    },
    'sumr8lkz': {
      'es': 'Políticas URL',
      'en': 'URL Policies',
    },
    'r2s3jgy7': {
      'es': 'Sistema de subasta de precio',
      'en': 'Price auction system',
    },
    'jgy080cd': {
      'es': 'Pagos con tarjeta',
      'en': 'Card payments',
    },
    'gx634oii': {
      'es': 'Sistema de paquetería',
      'en': 'Parcel system',
    },
    'hbmt58wq': {
      'es': 'Verificación con twilio',
      'en': 'Verification with Twilio',
    },
    'mszgt3le': {
      'es': 'AccountSid - Twilio',
      'en': 'AccountSid - Twilio',
    },
    'ednmvg2s': {
      'es': 'authToken - Twilio',
      'en': 'authToken - Twilio',
    },
    '76z4shg0': {
      'es': 'Service SID - Twilio',
      'en': 'Service SID - Twilio',
    },
    'kgxrlw19': {
      'es': 'One signal - App id',
      'en': 'One Signal - App ID',
    },
    '95nenod1': {
      'es': 'One signal - Id channel',
      'en': 'One signal - Id channel',
    },
    '8dh20h2b': {
      'es': 'One signal - Rest Api key',
      'en': 'One Signal - Rest API Key',
    },
    '0shzdilh': {
      'es': 'Guardar cambios',
      'en': 'Save changes',
    },
  },
  // suspendido
  {
    'j6c1etgj': {
      'es': 'Tu cuenta de pasajero a sido suspendida',
      'en': 'Your passenger account has been suspended',
    },
    '2buou1o4': {
      'es':
          'Comunícate con el área administrativa para más detalles de tu suspensión',
      'en':
          'Contact the administrative area for more details about your suspension.',
    },
    't3jzyeyo': {
      'es': 'Número soporte ',
      'en': 'Support number',
    },
    'avm9rz0c': {
      'es': 'Saldo',
      'en': 'Balance',
    },
    'h3xeyffn': {
      'es':
          'Este es tu saldo total actual que sera descontado siempre que realices un servicio y se concluya de manera exitosa por la aplicación',
      'en': '',
    },
    'tp4nlttc': {
      'es': 'Aceptar',
      'en': 'Accept',
    },
  },
  // componenteHistorialPasajero
  {
    'c1ek7jj2': {
      'es': 'Historial de servicios',
      'en': '',
    },
  },
  // componenteHistorialConductor
  {
    'q6ehydm1': {
      'es': 'Historial de servicios',
      'en': '',
    },
  },
  // metodosPago
  {
    'pbs6ba01': {
      'es': 'Métodos de pago habilitados',
      'en': 'Enabled payment methods',
    },
    '9ekbnzre': {
      'es': 'Agregar método de pago',
      'en': 'Add payment method',
    },
    '14jgh24v': {
      'es': 'Nuevo método de pago',
      'en': 'New payment method',
    },
    '262ji1kt': {
      'es': 'Nombre nuevo método',
      'en': 'New method name',
    },
    'xkpq6vu0': {
      'es': 'Guardar cambios',
      'en': 'Save changes',
    },
  },
  // calendario
  {
    'cedymcpw': {
      'es': 'Seleccionar periodo de fechas',
      'en': '',
    },
    '83bx1d1n': {
      'es': 'Borrar selección',
      'en': 'Clear selection',
    },
    'q0y50u5j': {
      'es': 'Confirmar fechas',
      'en': 'Confirm dates',
    },
  },
  // notificacionEnviar
  {
    'g52xj67e': {
      'es': 'Seleccionar',
      'en': 'Select',
    },
    'qgyncyxv': {
      'es': 'Search...',
      'en': '',
    },
    '57mxat4p': {
      'es': 'todos',
      'en': 'all',
    },
    '7m41r6ct': {
      'es': 'conductores',
      'en': 'drivers',
    },
    'x1676fiq': {
      'es': 'pasajeros',
      'en': 'passengers',
    },
    '94lqpaum': {
      'es': 'Escribe aquí tu sugerencia...',
      'en': 'Write your suggestion here...',
    },
    'm2ju3023': {
      'es': 'Escribe la descripción de la notificación',
      'en': 'Write the description of the notification',
    },
    'q1vmgv3d': {
      'es': 'Ingresa un titulo',
      'en': 'Enter a title',
    },
    'xun52not': {
      'es': 'Mínimo 5 caracteres',
      'en': 'Minimum 5 characters',
    },
    '9zzvdgj3': {
      'es': 'Máximo 30 caracteres',
      'en': 'Maximum 30 characters',
    },
    'zzjd2y14': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'lciqkd6l': {
      'es': 'Ingresa un mensaje',
      'en': 'Enter a message',
    },
    'qeug27no': {
      'es': 'Mínimo 20 caracteres',
      'en': 'Minimum 20 characters',
    },
    'umiv87pm': {
      'es': 'Máximo 150 caracteres',
      'en': 'Maximum 150 characters',
    },
    'nsqzzoq1': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'q4yucfuw': {
      'es': 'Enviar sugerencia',
      'en': 'Submit suggestion',
    },
  },
  // Miscellaneous
  {
    'l49zawei': {
      'es':
          'Habilita el permiso de ubicación para poder mejorar la experiencia en tus viajes',
      'en': 'Enable location permission to improve your travel experience.',
    },
    'qpiiks9p': {
      'es':
          'Necesitamos permisos para acceder a la camara de tu tel[efono, podr[as subir tu foto de perfil y personalizar tu experiencia en la app',
      'en':
          'We need permission to access your phone\'s camera, you could upload your profile picture and personalize your experience in the app',
    },
    'fmbaugpa': {
      'es': '',
      'en':
          'In order to upload data, this app requires permission to access the photo library.',
    },
    'm0zeh5ku': {
      'es': 'es necesario acceder a la verificacion biometrica',
      'en': 'It is necessary to access biometric verification',
    },
    'ds2365ec': {
      'es':
          'Habilita el permiso de acceso a la ubicación para poder notificar sobre tus viajes',
      'en':
          'Enable location access permission to be able to notify about your trips',
    },
    'e44sneki': {
      'es': 'Error: [error]',
      'en': 'Error: [error]',
    },
    'qwpfjak8': {
      'es': 'Correo de restablecimiento de contraseña enviado',
      'en': 'Password reset email sent',
    },
    'g40rglbr': {
      'es': 'Se requiere correo electrónico para restablecer la contraseña',
      'en': 'Email is required for password reset',
    },
    'ti01lrwq': {
      'es': 'El número de teléfono es obligatorio y debe comenzar con “+”.',
      'en': 'Phone number is required and must start with “+”.',
    },
    'w1i85k67': {
      'es': 'Las contraseñas no coinciden.',
      'en': 'Passwords don’t match.',
    },
    'w253mv7g': {
      'es': 'Ingresa el código de verificación por SMS',
      'en': 'Enter SMS verification code',
    },
    'gi3zirsa': {
      'es':
          'Ha pasado demasiado tiempo desde tu último inicio de sesión. Por favor, vuelve a iniciar sesión antes de eliminar tu cuenta.',
      'en':
          'It\'s been too long since your last login. Please log in again before deleting your account.',
    },
    '6womoq74': {
      'es':
          'Ha pasado demasiado tiempo desde tu último inicio de sesión. Por favor, vuelve a iniciar sesión antes de actualizar tu correo electrónico.',
      'en':
          'It\'s been too long since your last login. Please log in again before updating your email.',
    },
    'qcpwh5rf': {
      'es': 'Correo de confirmación de cambio de email enviado',
      'en': 'Email change confirmation email sent',
    },
    'fd1128c9': {
      'es': 'El correo ya está en uso por otra cuenta.',
      'en': 'Email already in use by another account.',
    },
    'nrkhju8g': {
      'es':
          '\tLas credenciales suministradas son incorrectas, están mal formadas o han expirado.',
      'en':
          'The supplied auth credential is incorrect, malformed, or has expired.',
    },
    'x93g1rlb': {
      'es': '\tFormato de archivo no válido',
      'en': 'Invalid file format',
    },
    't95w87z0': {
      'es': 'Subiendo archivo…',
      'en': 'Uploading file…',
    },
    'qxub8ofd': {
      'es': 'Archivo subido correctamente',
      'en': 'File uploaded successfully',
    },
    '9pwjkxrv': {
      'es': 'Error al subir el archivo.',
      'en': 'Failed to upload file.',
    },
    'yim2gkti': {
      'es': '',
      'en': '',
    },
    'sw42j5qc': {
      'es': 'Seleccionar origen',
      'en': '\tChoose source',
    },
    'p2kcoqpi': {
      'es': 'Galería',
      'en': 'Gallery',
    },
    'kz3zrlh6': {
      'es': 'Galería',
      'en': 'Gallery',
    },
    '2pmosnv5': {
      'es': 'Galería',
      'en': 'Gallery',
    },
    'upj64ajc': {
      'es': 'Cámara',
      'en': 'Camera',
    },
    'g25wa25m': {
      'es': '',
      'en': '',
    },
    '3rew2gwn': {
      'es': '',
      'en': '',
    },
    '94y4ogpa': {
      'es': '',
      'en': '',
    },
    'l30dzrza': {
      'es': '',
      'en': '',
    },
  },
].reduce((a, b) => a..addAll(b));
