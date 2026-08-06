import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/auth/firebase_auth/auth_util.dart';

double extraerLatyLong(
  String tipo,
  LatLng coords,
) {
  // si "tipo" es igual a "lat" extraer solo la latitude del arugmento "coords" si es "lng" extraer la longitude , retornar todo en double
  if (tipo == 'lat') {
    return coords.latitude;
  } else if (tipo == 'lng') {
    return coords.longitude;
  }
  return 0.0; // Return 0.0 if tipo is neither 'lat' nor 'lng'
}

DocumentReference convertPlaceIdToDocumentId(String placeId) {
  // QUIERO CONVERTIR EL ARGUMENTO 1 EN UN DOCUMENT REFERENCE
  return FirebaseFirestore.instance.collection('places').doc(placeId);
}

List<LatLng> decodePolyline(String encodedPolyline) {
  List<LatLng> polylineCoordinates = [];
  int index = 0;
  int len = encodedPolyline.length;
  int lat = 0;
  int lng = 0;

  while (index < len) {
    // Decodificar latitud
    int b, shift = 0, result = 0;
    do {
      b = encodedPolyline.codeUnitAt(index++) - 63;
      result |= (b & 0x1f) << shift;
      shift += 5;
    } while (b >= 0x20);
    lat += (result & 1) != 0 ? ~(result >> 1) : (result >> 1);

    // Decodificar longitud
    shift = 0;
    result = 0;
    do {
      b = encodedPolyline.codeUnitAt(index++) - 63;
      result |= (b & 0x1f) << shift;
      shift += 5;
    } while (b >= 0x20);
    lng += (result & 1) != 0 ? ~(result >> 1) : (result >> 1);

    // Agregar coordenada a la lista
    polylineCoordinates.add(LatLng(lat / 1E5, lng / 1E5));
  }

  return polylineCoordinates;
}

List<dynamic> getListaPaisesTelefono() {
  return [
    {
      "pais": "Paraguay",
      "codigo": "+595",
      "bandera": "https://flagcdn.com/w80/py.png"
    },
    {
      "pais": "Colombia",
      "codigo": "+57",
      "bandera": "https://flagcdn.com/w80/co.png"
    },
    {
      "pais": "Ecuador",
      "codigo": "+593",
      "bandera": "https://flagcdn.com/w80/ec.png"
    },
    {
      "pais": "Perú",
      "codigo": "+51",
      "bandera": "https://flagcdn.com/w80/pe.png"
    },
    {
      "pais": "Bolivia",
      "codigo": "+591",
      "bandera": "https://flagcdn.com/w80/bo.png"
    },
    {
      "pais": "Argentina",
      "codigo": "+54",
      "bandera": "https://flagcdn.com/w80/ar.png"
    },
    {
      "pais": "Chile",
      "codigo": "+56",
      "bandera": "https://flagcdn.com/w80/cl.png"
    },
    {
      "pais": "Costa Rica",
      "codigo": "+506",
      "bandera": "https://flagcdn.com/w80/cr.png"
    },
    {
      "pais": "Panamá",
      "codigo": "+507",
      "bandera": "https://flagcdn.com/w80/pa.png"
    },
    {
      "pais": "México",
      "codigo": "+52",
      "bandera": "https://flagcdn.com/w80/mx.png"
    },
    {
      "pais": "Estados Unidos",
      "codigo": "+1",
      "bandera": "https://flagcdn.com/w80/us.png"
    },
    {
      "pais": "España",
      "codigo": "+34",
      "bandera": "https://flagcdn.com/w80/es.png"
    },
    {
      "pais": "Brasil",
      "codigo": "+55",
      "bandera": "https://flagcdn.com/w80/br.png"
    },
    {
      "pais": "Uruguay",
      "codigo": "+598",
      "bandera": "https://flagcdn.com/w80/uy.png"
    },
    {
      "pais": "Guyana",
      "codigo": "+592",
      "bandera": "https://flagcdn.com/w80/gy.png"
    },
    {
      "pais": "Honduras",
      "codigo": "+504",
      "bandera": "https://flagcdn.com/w80/hn.png"
    },
    {
      "pais": "Guatemala",
      "codigo": "+502",
      "bandera": "https://flagcdn.com/w80/gt.png"
    },
    {
      "pais": "El Salvador",
      "codigo": "+503",
      "bandera": "https://flagcdn.com/w80/sv.png"
    }
  ];
}

dynamic convertirJSONaString(String texto) {
  // convierte el texto en JSON
  return jsonDecode(texto); // Convert the text to JSON
}

String convertirKilometrosYMetros(String? string) {
  // en el argumento string, te voy a enviar un texto que debes convertir a double, luego debes calcular si es es mayor a 999 entonces retornar un texto con el valor y al lado km , ejemplo "1.5km" pero si es menor a 999 entonces retornar el texto como si fueran metros ejemplo "246 m" , para lograr eso recuerda redondear los valores, si el valor es nulo o esta vacio o es un cero, devuelve un texto que diga "nulo"
  if (string == null || string.isEmpty || string == '0') {
    return 'nulo';
  }

  double value = double.tryParse(string) ?? 0.0;

  if (value >= 999) {
    return '${(value / 1000).toStringAsFixed(1)} km';
  } else {
    return '${value.round()} m';
  }
}

LatLng convertirCoordenadas(
  String lat,
  String lng,
) {
  // te enviare la latitude en el argumento "lat" y la longitude en el argumento "lng" quiero que me lo conviertas en un formato LatLng de flutter flow y me lo retornes
  double latitude = double.parse(lat);
  double longitude = double.parse(lng);
  return LatLng(latitude, longitude);
}

double convertirStringDouble(String precio) {
  // convierte el "precio" en un double
  return double.tryParse(precio) ??
      0.0; // Convierte el string a double, devuelve 0.0 si no es posible
}

double? calculateProgress(InfoRegistroStruct datos) {
  // Total de campos a validar.
  const int totalFields = 13;
  int filledFields = 0;

  // Validación de cada campo:
  if (datos.perfil != null && datos.perfil.isNotEmpty) {
    filledFields++;
  }
  if (datos.cedulaFrontal != null && datos.cedulaFrontal.isNotEmpty) {
    filledFields++;
  }
  if (datos.cedulaTrasera != null && datos.cedulaTrasera.isNotEmpty) {
    filledFields++;
  }
  if (datos.licenciaFrontal != null && datos.licenciaFrontal.isNotEmpty) {
    filledFields++;
  }
  if (datos.licenciaTrasera != null && datos.licenciaTrasera.isNotEmpty) {
    filledFields++;
  }
  // Validación del nuevo campo: poliza (antes SOAT).
  if (datos.poliza != null && datos.poliza.isNotEmpty) {
    filledFields++;
  }
  // Validación del nuevo campo: tarjetaPropiedad (antes TarjetaPropiedad).
  if (datos.tarjetaPropiedad != null && datos.tarjetaPropiedad.isNotEmpty) {
    filledFields++;
  }
  if (datos.vehiculo != null && datos.vehiculo.isNotEmpty) {
    filledFields++;
  }
  if (datos.categoria != null && datos.categoria.isNotEmpty) {
    filledFields++;
  }
  if (datos.placas != null && datos.placas.isNotEmpty) {
    filledFields++;
  }
  if (datos.ano != null && datos.ano.isNotEmpty) {
    filledFields++;
  }
  if (datos.modelo != null && datos.modelo.isNotEmpty) {
    filledFields++;
  }
  if (datos.marca != null && datos.marca.isNotEmpty) {
    filledFields++;
  }

  // Cálculo del progreso (0.0 a 1.0).
  double progress = filledFields / totalFields;
  return progress;
}

int countFilledItems(InfoRegistroStruct datos) {
  int filledCount = 0;

  if (datos.perfil != null && datos.perfil.isNotEmpty) {
    filledCount++;
  }
  if (datos.cedulaFrontal != null && datos.cedulaFrontal.isNotEmpty) {
    filledCount++;
  }
  if (datos.cedulaTrasera != null && datos.cedulaTrasera.isNotEmpty) {
    filledCount++;
  }
  if (datos.licenciaFrontal != null && datos.licenciaFrontal.isNotEmpty) {
    filledCount++;
  }
  if (datos.licenciaTrasera != null && datos.licenciaTrasera.isNotEmpty) {
    filledCount++;
  }
  if (datos.poliza != null && datos.poliza.isNotEmpty) {
    filledCount++;
  }
  if (datos.tarjetaPropiedad != null && datos.tarjetaPropiedad.isNotEmpty) {
    filledCount++;
  }
  if (datos.vehiculo != null && datos.vehiculo.isNotEmpty) {
    filledCount++;
  }
  if (datos.categoria != null && datos.categoria.isNotEmpty) {
    filledCount++;
  }
  if (datos.placas != null && datos.placas.isNotEmpty) {
    filledCount++;
  }
  if (datos.ano != null && datos.ano.isNotEmpty) {
    filledCount++;
  }
  if (datos.modelo != null && datos.modelo.isNotEmpty) {
    filledCount++;
  }
  if (datos.marca != null && datos.marca.isNotEmpty) {
    filledCount++;
  }

  return filledCount;
}

bool detectarDriver(InfoRegistroStruct? data) {
  // Si data es null, no hay información
  if (data == null) {
    return false;
  }

  // Acceder al campo 'categoria' directamente
  // Si es null o está vacío, retornar false
  if (data.categoria == null || data.categoria!.trim().isEmpty) {
    return false;
  }

  // Si pasa todas las validaciones, retornar true
  return true;
}

String convertirDocRefConductor(DocumentReference referencia) {
  // quiero que obtengas el id de la referencia y la conviertas en un string
  return referencia
      .id; // Obtiene el ID de la referencia y lo convierte en un string
}

String calcularDistanciaKm(
  LatLng coordenadasUsuario,
  LatLng coordenadasDireccionPedido,
) {
  // Convertir grados a radianes inline
  final lat1 = coordenadasUsuario.latitude * math.pi / 180;
  final lon1 = coordenadasUsuario.longitude * math.pi / 180;
  final lat2 = coordenadasDireccionPedido.latitude * math.pi / 180;
  final lon2 = coordenadasDireccionPedido.longitude * math.pi / 180;

  // Haversine en metros
  const earthRadiusMeters = 6371000.0;
  final dLat = lat2 - lat1;
  final dLon = lon2 - lon1;
  final a = math.pow(math.sin(dLat / 2), 2) +
      math.cos(lat1) * math.cos(lat2) * math.pow(math.sin(dLon / 2), 2);
  final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  final distanciaMeters = earthRadiusMeters * c;

  if (distanciaMeters > 999) {
    // Mostrar en kilómetros con un decimal
    final km = distanciaMeters / 1000;
    return '${km.toStringAsFixed(1)} KM';
  } else {
    // Mostrar en metros redondeados
    final m = distanciaMeters.round();
    return '$m m';
  }
}

bool validarOferta(
  ServiciosRecord servicio,
  DocumentReference userRef,
) {
  final lista = servicio.contraofertas;
  if (lista != null) {
    for (final contra in lista) {
      final ref = contra.id; // Ajusta al nombre exacto de tu struct
      if (ref != null && ref == userRef) {
        return true;
      }
    }
  }
  return false;
}

double calcularComision(
  int comision,
  String tipo,
  double valor,
) {
  // si tipo es igual a "comision" entonces haz la siguiente operacion valor * comision , dividido entre 100 y retornar el resultado , pero si tipo es igual a "total" entonces haz la misma operacion solo que al final a "valor" le restas el resultado y me retornas el resultado
  double resultado = (valor * comision) / 100;
  if (tipo == "comision") {
    return resultado;
  } else if (tipo == "total") {
    return valor - resultado;
  }
  return 0.0; // Retorna 0 si el tipo no es válido
}

DocumentReference convertirDocRefServicio(String uid) {
  // quiero que me conviertas el argumento "uid" en un document reference de la coleccion "servicios"
  return FirebaseFirestore.instance.collection('servicios').doc(uid);
}

DocumentReference convertirDocRefDriverLocation(String uid) {
  // quiero convertir el uid en un document reference de driver locations
  return FirebaseFirestore.instance.collection('driverLocations').doc(uid);
}

DocumentReference convertirDocRefOportunidad(String uid) {
  return FirebaseFirestore.instance.collection('serviceOpportunities').doc(uid);
}

String calcularTiempoLlegada(
  LatLng origen,
  LatLng destino,
  DateTime horaActual,
  double velocidadKmH,
) {
  // Necesito una función Dart en FlutterFlow que calcule la hora estimada de llegada entre dos puntos (LatLng origen, LatLng destino) y una hora de partida (DateTime), usando fórmula de Haversine para distancia + 2 min extra, y velocidad configurable (km/h). Que devuelva un String “HH:mm”. No incluir imports ni dependencias externas en el cuerpo: usa sólo seno, coseno, atan2, sqrt y pi de dart:math (importado en common imports).
  const double radioTierra = 6371.0; // Radio de la Tierra en km

  double lat1 = origen.latitude * (math.pi / 180);
  double lat2 = destino.latitude * (math.pi / 180);
  double deltaLat = (destino.latitude - origen.latitude) * (math.pi / 180);
  double deltaLon = (destino.longitude - origen.longitude) * (math.pi / 180);

  double a = math.sin(deltaLat / 2) * math.sin(deltaLat / 4) +
      math.cos(lat1) *
          math.cos(lat2) *
          math.sin(deltaLon / 2) *
          math.sin(deltaLon / 2);
  double c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));

  double distanciaKm = radioTierra * c; // Distancia en km
  double tiempoHoras = (distanciaKm / velocidadKmH) +
      (2.0 / 60.0); // Tiempo en horas (2 min extra)

  DateTime tiempoLlegada = horaActual.add(Duration(
      hours: tiempoHoras.toInt(), minutes: ((tiempoHoras % 1) * 60).toInt()));

  return DateFormat('HH:mm').format(tiempoLlegada);
}

String convertirMayusculas(String texto) {
  // quiero pasarte un texto en el argumento texto y debes convertir todo en mayusculas por favor
  return texto.toUpperCase();
}

DocumentReference convertirDocRefCalificacion(DocumentReference ref) {
  // quiero convertir el arugmento ref que es un document reference de la coelccion calificaciones en un document reference de servicios_historial
// Asumiendo que el ID del documento en la colección 'calificaciones' es el mismo que en 'servicios_historial'
  String newDocId = ref.id; // Obtener el ID del documento de calificaciones
  return FirebaseFirestore.instance.collection('servicios_historial').doc(
      newDocId); // Crear un nuevo DocumentReference para servicios_historial
}

String convertirDocCalificacionString(DocumentReference ref) {
  // quiero que extraigas el id del document reference del argumento y me lo retornes en un string
  return ref
      .id; // Extrae el ID del DocumentReference y lo retorna como un String
}

String calcularPromedio(
  int suma,
  int total,
) {
  if (total == 0) {
    return '0.0';
  }
  // 1) Calcula el promedio
  double prom = suma / total;

  // 2) Redondea a un decimal
  double redondeado = (prom * 10).roundToDouble() / 10.0;

  // 3) Asegura el rango [0.0, 5.0]
  if (redondeado < 0.0) redondeado = 0.0;
  if (redondeado > 5.0) redondeado = 5.0;

  // 4) Devuelve siempre con 1 decimal
  return redondeado.toStringAsFixed(1);
}

String tiempoDesdeRegistro(
  DateTime registro,
  DateTime ahora,
  String languageCode,
) {
  final diff = ahora.difference(registro);
  final isEnglish = languageCode.toLowerCase().startsWith('en');

  // Menos de 1 h / Less than 1h
  if (diff.inMinutes < 60) {
    return isEnglish ? 'New' : 'Nuevo';
  }

  // Horas / Hours
  if (diff.inHours < 24) {
    final h = diff.inHours;
    if (isEnglish) {
      return h == 1 ? '1 hour' : '$h hours';
    } else {
      return h == 1 ? '1 hora' : '$h horas';
    }
  }

  // Días (< 30 días) / Days (< 30 days)
  if (diff.inDays < 30) {
    final d = diff.inDays;
    if (isEnglish) {
      return d == 1 ? '1 day' : '$d days';
    } else {
      return d == 1 ? '1 día' : '$d días';
    }
  }

  // Meses y días (< 365 días) / Months and days (< 365 days)
  if (diff.inDays < 365) {
    final months = diff.inDays ~/ 30;
    final days = diff.inDays % 30;
    if (isEnglish) {
      final mesStr = months == 1 ? '1 month' : '$months months';
      if (days == 0) {
        return mesStr;
      }
      final diaStr = days == 1 ? '1 day' : '$days days';
      return '$mesStr $diaStr';
    } else {
      final mesStr = months == 1 ? '1 mes' : '$months meses';
      if (days == 0) {
        return mesStr;
      }
      final diaStr = days == 1 ? '1 día' : '$days días';
      return '$mesStr $diaStr';
    }
  }

  // Años / Years
  final years = diff.inDays ~/ 365;
  if (isEnglish) {
    return years == 1 ? '1 year' : '$years years';
  } else {
    return years == 1 ? '1 año' : '$years años';
  }
}

double calcularRatingEstrellas(
  int suma,
  int total,
) {
  // 1) Si no hay calificaciones, devolvemos 0.0
  if (total == 0) return 0.0;

  // 2) Calcula el promedio
  double prom = suma / total;

  // 3) Redondea a un decimal
  double redondeado = (prom * 10).roundToDouble() / 10.0;

  // 4) Asegura el rango [0.0, 5.0]
  if (redondeado < 0.0) redondeado = 0.0;
  if (redondeado > 5.0) redondeado = 5.0;

  return redondeado;
}

String calcularDuracion(
  DateTime inicio,
  DateTime fin,
) {
  // Si el fin es anterior al inicio, devolvemos 0.
  if (fin.isBefore(inicio)) {
    return '0 min.';
  }

  final duracion = fin.difference(inicio);
  final horas = duracion.inHours;
  final minutos = duracion.inMinutes % 60;

  if (horas > 0) {
    // Ejemplo: 1h 5min.
    return '${horas}h ${minutos}min.';
  } else {
    // Ejemplo: 35 min.
    return '${minutos} min.';
  }
}

String doubleAString(double valor) {
  // Convertir el double a entero para eliminar decimales.
  final int valorEntero = valor.toInt();

  // Usar Intl.NumberFormat con locale 'es' y patrón "#,###"
  // De esta forma, los miles se separan con puntos y no se muestran decimales.
  final formatter = NumberFormat('#,###', 'es');
  return formatter.format(valorEntero);
}

String recortarTexto(String texto) {
  // quiero recortar un texto que quede maximo 10 caracteres
  return texto.length > 10 ? texto.substring(0, 10) : texto;
}

String descomponerLatLng(LatLng coordenadas) {
  //  te enviare unas coordenadas en el argumneto "coordenadas" y debes regresarme un string asi "6.34545,-75.43534" como ejemplo pero algo asi, sin los "
  return '${coordenadas.latitude},${coordenadas.longitude}';
}

String formatDistance(int distanciaMeters) {
  if (distanciaMeters == 0) {
    return '';
  } else if (distanciaMeters > 999) {
    final km = distanciaMeters / 1000;
    return '${km.toStringAsFixed(1)} km';
  } else {
    return '${distanciaMeters.round()} m';
  }
}

String obtenerInicial(String texto) {
  final trimmed = texto.trim();
  if (trimmed.isEmpty) {
    return '';
  }
  return trimmed[0].toUpperCase();
}

String maskCode(String stringcode) {
  // 1. Convertir todo a mayúsculas
  final upper = stringcode.toUpperCase();

  // 2. Recortar a 18 caracteres si excede
  final truncated = upper.length > 18 ? upper.substring(0, 18) : upper;

  // 3. Si es muy corto (≤ 6), devolver tal cual
  if (truncated.length <= 6) {
    return truncated;
  }

  // 4. Partir en primeras 4 y últimas 2 posiciones
  final firstPart = truncated.substring(0, 4);
  final lastPart = truncated.substring(truncated.length - 2);

  // 5. Máscara fija de 12 asteriscos
  const mask = '************';

  // 6. Combinar y devolver
  return '$firstPart$mask$lastPart';
}

String stringToString(String input) {
  return input;
}

double netEarningsToday(List<ServiciosHistorialRecord>? registros) {
  if (registros == null || registros.isEmpty) {
    return 0.0;
  }
  final now = DateTime.now();
  double total = 0.0;
  double totalComision = 0.0;

  for (final r in registros) {
    if (r.estado != 'Finalizado') continue;
    final dt = r.times?.fechaConcluido;
    if (dt == null ||
        dt.year != now.year ||
        dt.month != now.month ||
        dt.day != now.day) {
      continue;
    }
    final precio = r.precioBase ?? 0.0;
    final pct = (r.porcentajeComision ?? 0.0) / 100.0;
    total += precio;
    totalComision += precio * pct;
  }

  return total - totalComision;
}

double? sumarPorTipoYFecha(
  List<MovimientosRecord> registros,
  DateTime? fechaInicio,
  DateTime? fechaFin,
  String tipoFiltro,
) {
  final now = DateTime.now();
  final inicio = fechaInicio != null
      ? DateTime(fechaInicio.year, fechaInicio.month, fechaInicio.day)
      : DateTime(now.year, now.month, now.day);
  final fin = fechaFin != null
      ? DateTime(fechaFin.year, fechaFin.month, fechaFin.day, 23, 59, 59, 999)
      : DateTime(now.year, now.month, now.day, 23, 59, 59, 999);

  double total = 0.0;

  for (final doc in registros) {
    final fechaDoc = doc.fecha;
    if (fechaDoc == null ||
        fechaDoc.isBefore(inicio) ||
        fechaDoc.isAfter(fin)) {
      continue;
    }

    if ((doc.tipo ?? '') != tipoFiltro) {
      continue;
    }

    total += (doc.valor ?? 0).toDouble();
  }

  return total;
}

int contarPorTipoYFecha(
  DateTime? fechaInicio,
  DateTime? fechaFin,
  List<MovimientosRecord> registros,
  String tipoFiltro,
) {
  final now = DateTime.now();
  final inicio = fechaInicio != null
      ? DateTime(fechaInicio.year, fechaInicio.month, fechaInicio.day)
      : DateTime(now.year, now.month, now.day);
  final fin = fechaFin != null
      ? DateTime(fechaFin.year, fechaFin.month, fechaFin.day, 23, 59, 59, 999)
      : DateTime(now.year, now.month, now.day, 23, 59, 59, 999);

  var count = 0;

  for (final doc in registros) {
    final movFecha = doc.fecha;
    if (movFecha == null ||
        movFecha.isBefore(inicio) ||
        movFecha.isAfter(fin)) {
      continue;
    }
    if ((doc.tipo ?? '') != tipoFiltro) {
      continue;
    }
    count++;
  }

  return count;
}
