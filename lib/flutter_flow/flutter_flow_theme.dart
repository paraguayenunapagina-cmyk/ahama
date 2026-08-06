// ignore_for_file: overridden_fields, annotate_overrides

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:shared_preferences/shared_preferences.dart';

const kThemeModeKey = '__theme_mode__';

SharedPreferences? _prefs;

abstract class FlutterFlowTheme {
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();

  static ThemeMode get themeMode {
    final darkMode = _prefs?.getBool(kThemeModeKey);
    return darkMode == null
        ? ThemeMode.system
        : darkMode
            ? ThemeMode.dark
            : ThemeMode.light;
  }

  static void saveThemeMode(ThemeMode mode) => mode == ThemeMode.system
      ? _prefs?.remove(kThemeModeKey)
      : _prefs?.setBool(kThemeModeKey, mode == ThemeMode.dark);

  static FlutterFlowTheme of(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? DarkModeTheme()
        : LightModeTheme();
  }

  @Deprecated('Use primary instead')
  Color get primaryColor => primary;
  @Deprecated('Use secondary instead')
  Color get secondaryColor => secondary;
  @Deprecated('Use tertiary instead')
  Color get tertiaryColor => tertiary;

  late Color primary;
  late Color secondary;
  late Color tertiary;
  late Color alternate;
  late Color primaryText;
  late Color secondaryText;
  late Color primaryBackground;
  late Color secondaryBackground;
  late Color accent1;
  late Color accent2;
  late Color accent3;
  late Color accent4;
  late Color success;
  late Color warning;
  late Color error;
  late Color info;

  late Color colorBotonesSinPresionar;
  late Color fondosPrincipales;
  late Color fondosFields;
  late Color textos;
  late Color puntoA;
  late Color puntoB;
  late Color mensajeExito;
  late Color mensajeError;
  late Color colorBotonesSecundarios;
  late Color bordeEnfocado;
  late Color textosSecundarios;
  late Color botonesOpcionesViaje;
  late Color presionadoOpciones;
  late Color etiquetaPlaca;
  late Color textoPlaca;
  late Color fondoEmergencia;
  late Color categoriaSeleccionada;
  late Color categoriaNoseleccionada;
  late Color botonesPresionado;
  late Color barraCarga;
  late Color fondoCartera;
  late Color fondoComision;
  late Color fondoGanancia;
  late Color fondoPendiente;
  late Color fondoRecarga;
  late Color iconoComision;
  late Color iconoGanancia;
  late Color iconoPendiente;
  late Color iconoRecarga;
  late Color gananciaDia;
  late Color esperandoContenedor;
  late Color esperandoTexto;
  late Color tarjetaFondo;
  late Color tarjetaIcono;
  late Color conectarydesconectar;
  late Color estrellas;
  late Color colorFondoContacto;
  late Color colorInicialContacto;
  late Color separadoresPerfil;
  late Color codigoSMS;
  late Color botonFaltaInfo;
  late Color botonCompletado;
  late Color activoAdminCajon;
  late Color activoTexto;
  late Color pendienteAdminCajon;
  late Color pendienteTexto;
  late Color suspendidoAdminCajon;
  late Color suspendidoTexto;
  late Color fondoSideBarAdmin;
  late Color circuloCarritoColor;
  late Color mouseRegion;
  late Color colorOscuroSideBarAdmin;
  late Color buscandoConductor;
  late Color esperandoConductor;
  late Color conductorLlego;
  late Color conductorEnCamino;

  FFDesignTokens get designToken => FFDesignTokens(this);

  @Deprecated('Use displaySmallFamily instead')
  String get title1Family => displaySmallFamily;
  @Deprecated('Use displaySmall instead')
  TextStyle get title1 => typography.displaySmall;
  @Deprecated('Use headlineMediumFamily instead')
  String get title2Family => typography.headlineMediumFamily;
  @Deprecated('Use headlineMedium instead')
  TextStyle get title2 => typography.headlineMedium;
  @Deprecated('Use headlineSmallFamily instead')
  String get title3Family => typography.headlineSmallFamily;
  @Deprecated('Use headlineSmall instead')
  TextStyle get title3 => typography.headlineSmall;
  @Deprecated('Use titleMediumFamily instead')
  String get subtitle1Family => typography.titleMediumFamily;
  @Deprecated('Use titleMedium instead')
  TextStyle get subtitle1 => typography.titleMedium;
  @Deprecated('Use titleSmallFamily instead')
  String get subtitle2Family => typography.titleSmallFamily;
  @Deprecated('Use titleSmall instead')
  TextStyle get subtitle2 => typography.titleSmall;
  @Deprecated('Use bodyMediumFamily instead')
  String get bodyText1Family => typography.bodyMediumFamily;
  @Deprecated('Use bodyMedium instead')
  TextStyle get bodyText1 => typography.bodyMedium;
  @Deprecated('Use bodySmallFamily instead')
  String get bodyText2Family => typography.bodySmallFamily;
  @Deprecated('Use bodySmall instead')
  TextStyle get bodyText2 => typography.bodySmall;

  String get displayLargeFamily => typography.displayLargeFamily;
  bool get displayLargeIsCustom => typography.displayLargeIsCustom;
  TextStyle get displayLarge => typography.displayLarge;
  String get displayMediumFamily => typography.displayMediumFamily;
  bool get displayMediumIsCustom => typography.displayMediumIsCustom;
  TextStyle get displayMedium => typography.displayMedium;
  String get displaySmallFamily => typography.displaySmallFamily;
  bool get displaySmallIsCustom => typography.displaySmallIsCustom;
  TextStyle get displaySmall => typography.displaySmall;
  String get headlineLargeFamily => typography.headlineLargeFamily;
  bool get headlineLargeIsCustom => typography.headlineLargeIsCustom;
  TextStyle get headlineLarge => typography.headlineLarge;
  String get headlineMediumFamily => typography.headlineMediumFamily;
  bool get headlineMediumIsCustom => typography.headlineMediumIsCustom;
  TextStyle get headlineMedium => typography.headlineMedium;
  String get headlineSmallFamily => typography.headlineSmallFamily;
  bool get headlineSmallIsCustom => typography.headlineSmallIsCustom;
  TextStyle get headlineSmall => typography.headlineSmall;
  String get titleLargeFamily => typography.titleLargeFamily;
  bool get titleLargeIsCustom => typography.titleLargeIsCustom;
  TextStyle get titleLarge => typography.titleLarge;
  String get titleMediumFamily => typography.titleMediumFamily;
  bool get titleMediumIsCustom => typography.titleMediumIsCustom;
  TextStyle get titleMedium => typography.titleMedium;
  String get titleSmallFamily => typography.titleSmallFamily;
  bool get titleSmallIsCustom => typography.titleSmallIsCustom;
  TextStyle get titleSmall => typography.titleSmall;
  String get labelLargeFamily => typography.labelLargeFamily;
  bool get labelLargeIsCustom => typography.labelLargeIsCustom;
  TextStyle get labelLarge => typography.labelLarge;
  String get labelMediumFamily => typography.labelMediumFamily;
  bool get labelMediumIsCustom => typography.labelMediumIsCustom;
  TextStyle get labelMedium => typography.labelMedium;
  String get labelSmallFamily => typography.labelSmallFamily;
  bool get labelSmallIsCustom => typography.labelSmallIsCustom;
  TextStyle get labelSmall => typography.labelSmall;
  String get bodyLargeFamily => typography.bodyLargeFamily;
  bool get bodyLargeIsCustom => typography.bodyLargeIsCustom;
  TextStyle get bodyLarge => typography.bodyLarge;
  String get bodyMediumFamily => typography.bodyMediumFamily;
  bool get bodyMediumIsCustom => typography.bodyMediumIsCustom;
  TextStyle get bodyMedium => typography.bodyMedium;
  String get bodySmallFamily => typography.bodySmallFamily;
  bool get bodySmallIsCustom => typography.bodySmallIsCustom;
  TextStyle get bodySmall => typography.bodySmall;

  Typography get typography => ThemeTypography(this);
}

class LightModeTheme extends FlutterFlowTheme {
  @Deprecated('Use primary instead')
  Color get primaryColor => primary;
  @Deprecated('Use secondary instead')
  Color get secondaryColor => secondary;
  @Deprecated('Use tertiary instead')
  Color get tertiaryColor => tertiary;

  late Color primary = const Color(0xFFF4C623);
  late Color secondary = const Color(0xFFFFA600);
  late Color tertiary = const Color(0xFFF4C623);
  late Color alternate = const Color(0xFF000000);
  late Color primaryText = const Color(0xFF14181B);
  late Color secondaryText = const Color(0xFF57636C);
  late Color primaryBackground = const Color(0xFFFFFFFF);
  late Color secondaryBackground = const Color(0xFFEEEEEE);
  late Color accent1 = const Color(0xFFE4E4E4);
  late Color accent2 = const Color(0xF9FF0000);
  late Color accent3 = const Color(0xFFF4C623);
  late Color accent4 = const Color(0xCCFFFFFF);
  late Color success = const Color(0xFF00E185);
  late Color warning = const Color(0xFFF9CF58);
  late Color error = const Color(0xFFFD2F3B);
  late Color info = const Color(0xFFFFFFFF);

  late Color colorBotonesSinPresionar = const Color(0xFFF4C623);
  late Color fondosPrincipales = const Color(0xFFFFFFFF);
  late Color fondosFields = const Color(0xFFF0F0F0);
  late Color textos = const Color(0xFFFFFFFF);
  late Color puntoA = const Color(0xFFF4C623);
  late Color puntoB = const Color(0xFFFFA600);
  late Color mensajeExito = const Color(0xFF0E8F3F);
  late Color mensajeError = const Color(0xFFFD2F3B);
  late Color colorBotonesSecundarios = const Color(0xFFF0F0F0);
  late Color bordeEnfocado = const Color(0xFFC2C2C2);
  late Color textosSecundarios = const Color(0xFF57636C);
  late Color botonesOpcionesViaje = const Color(0xFFF4C623);
  late Color presionadoOpciones = const Color(0xFFFFA600);
  late Color etiquetaPlaca = const Color(0xFFE8E8E8);
  late Color textoPlaca = const Color(0xFF000000);
  late Color fondoEmergencia = const Color(0xFFFD2F3B);
  late Color categoriaSeleccionada = const Color(0xFFE8F4FF);
  late Color categoriaNoseleccionada = const Color(0xA3F0F0F0);
  late Color botonesPresionado = const Color(0xFFFFA600);
  late Color barraCarga = const Color(0xFFF4C623);
  late Color fondoCartera = const Color(0xFFF6F5F8);
  late Color fondoComision = const Color(0xFFF0F0F0);
  late Color fondoGanancia = const Color(0xFFE2FFF3);
  late Color fondoPendiente = const Color(0xFFFFEBDC);
  late Color fondoRecarga = const Color(0xFFF6E7FF);
  late Color iconoComision = const Color(0xA3B8B8B8);
  late Color iconoGanancia = const Color(0xFF0BB459);
  late Color iconoPendiente = const Color(0xFFEE7418);
  late Color iconoRecarga = const Color(0xFF9C0CF1);
  late Color gananciaDia = const Color(0xFF262626);
  late Color esperandoContenedor = const Color(0xFFFEF6E3);
  late Color esperandoTexto = const Color(0xFF72573D);
  late Color tarjetaFondo = const Color(0xFFEDF2FF);
  late Color tarjetaIcono = const Color(0xFFFFA600);
  late Color conectarydesconectar = const Color(0xFFF4C623);
  late Color estrellas = const Color(0xFFF69E05);
  late Color colorFondoContacto = const Color(0xFFFFF2ED);
  late Color colorInicialContacto = const Color(0xFFF4C623);
  late Color separadoresPerfil = const Color(0xFFF9F9F9);
  late Color codigoSMS = const Color(0xFFF4C623);
  late Color botonFaltaInfo = const Color(0xFFD4D4D4);
  late Color botonCompletado = const Color(0xFFF4C623);
  late Color activoAdminCajon = const Color(0xFFF0FFF7);
  late Color activoTexto = const Color(0xFF02ED3F);
  late Color pendienteAdminCajon = const Color(0xFFFFF3EF);
  late Color pendienteTexto = const Color(0xFFFC5B27);
  late Color suspendidoAdminCajon = const Color(0xFFFFF0F1);
  late Color suspendidoTexto = const Color(0xFFF90718);
  late Color fondoSideBarAdmin = const Color(0xFFFFFFFF);
  late Color circuloCarritoColor = const Color(0xFFF4C623);
  late Color mouseRegion = const Color(0xFFF6F6F6);
  late Color colorOscuroSideBarAdmin = const Color(0xFF6B6C66);
  late Color buscandoConductor = const Color(0xFFEAF6FF);
  late Color esperandoConductor = const Color(0xFFFFF0DA);
  late Color conductorLlego = const Color(0xFFE7FFF7);
  late Color conductorEnCamino = const Color(0xFFF3E9FF);
}

abstract class Typography {
  String get displayLargeFamily;
  bool get displayLargeIsCustom;
  TextStyle get displayLarge;
  String get displayMediumFamily;
  bool get displayMediumIsCustom;
  TextStyle get displayMedium;
  String get displaySmallFamily;
  bool get displaySmallIsCustom;
  TextStyle get displaySmall;
  String get headlineLargeFamily;
  bool get headlineLargeIsCustom;
  TextStyle get headlineLarge;
  String get headlineMediumFamily;
  bool get headlineMediumIsCustom;
  TextStyle get headlineMedium;
  String get headlineSmallFamily;
  bool get headlineSmallIsCustom;
  TextStyle get headlineSmall;
  String get titleLargeFamily;
  bool get titleLargeIsCustom;
  TextStyle get titleLarge;
  String get titleMediumFamily;
  bool get titleMediumIsCustom;
  TextStyle get titleMedium;
  String get titleSmallFamily;
  bool get titleSmallIsCustom;
  TextStyle get titleSmall;
  String get labelLargeFamily;
  bool get labelLargeIsCustom;
  TextStyle get labelLarge;
  String get labelMediumFamily;
  bool get labelMediumIsCustom;
  TextStyle get labelMedium;
  String get labelSmallFamily;
  bool get labelSmallIsCustom;
  TextStyle get labelSmall;
  String get bodyLargeFamily;
  bool get bodyLargeIsCustom;
  TextStyle get bodyLarge;
  String get bodyMediumFamily;
  bool get bodyMediumIsCustom;
  TextStyle get bodyMedium;
  String get bodySmallFamily;
  bool get bodySmallIsCustom;
  TextStyle get bodySmall;
}

class ThemeTypography extends Typography {
  ThemeTypography(this.theme);

  final FlutterFlowTheme theme;

  String get displayLargeFamily => 'Inter Tight';
  bool get displayLargeIsCustom => false;
  TextStyle get displayLarge => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 64.0,
      );
  String get displayMediumFamily => 'Inter Tight';
  bool get displayMediumIsCustom => false;
  TextStyle get displayMedium => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 44.0,
      );
  String get displaySmallFamily => 'Inter Tight';
  bool get displaySmallIsCustom => false;
  TextStyle get displaySmall => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 36.0,
      );
  String get headlineLargeFamily => 'Inter Tight';
  bool get headlineLargeIsCustom => false;
  TextStyle get headlineLarge => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 32.0,
      );
  String get headlineMediumFamily => 'Inter Tight';
  bool get headlineMediumIsCustom => false;
  TextStyle get headlineMedium => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 28.0,
      );
  String get headlineSmallFamily => 'Inter Tight';
  bool get headlineSmallIsCustom => false;
  TextStyle get headlineSmall => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 24.0,
      );
  String get titleLargeFamily => 'Inter Tight';
  bool get titleLargeIsCustom => false;
  TextStyle get titleLarge => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 20.0,
      );
  String get titleMediumFamily => 'Inter Tight';
  bool get titleMediumIsCustom => false;
  TextStyle get titleMedium => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 18.0,
      );
  String get titleSmallFamily => 'Inter Tight';
  bool get titleSmallIsCustom => false;
  TextStyle get titleSmall => GoogleFonts.interTight(
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 16.0,
      );
  String get labelLargeFamily => 'Inter';
  bool get labelLargeIsCustom => false;
  TextStyle get labelLarge => GoogleFonts.inter(
        color: theme.secondaryText,
        fontWeight: FontWeight.normal,
        fontSize: 16.0,
      );
  String get labelMediumFamily => 'Inter';
  bool get labelMediumIsCustom => false;
  TextStyle get labelMedium => GoogleFonts.inter(
        color: theme.secondaryText,
        fontWeight: FontWeight.normal,
        fontSize: 14.0,
      );
  String get labelSmallFamily => 'Inter';
  bool get labelSmallIsCustom => false;
  TextStyle get labelSmall => GoogleFonts.inter(
        color: theme.secondaryText,
        fontWeight: FontWeight.normal,
        fontSize: 12.0,
      );
  String get bodyLargeFamily => 'Inter';
  bool get bodyLargeIsCustom => false;
  TextStyle get bodyLarge => GoogleFonts.inter(
        color: theme.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 16.0,
      );
  String get bodyMediumFamily => 'Inter';
  bool get bodyMediumIsCustom => false;
  TextStyle get bodyMedium => GoogleFonts.inter(
        color: theme.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 14.0,
      );
  String get bodySmallFamily => 'Inter';
  bool get bodySmallIsCustom => false;
  TextStyle get bodySmall => GoogleFonts.inter(
        color: theme.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 12.0,
      );
}

class DarkModeTheme extends FlutterFlowTheme {
  @Deprecated('Use primary instead')
  Color get primaryColor => primary;
  @Deprecated('Use secondary instead')
  Color get secondaryColor => secondary;
  @Deprecated('Use tertiary instead')
  Color get tertiaryColor => tertiary;

  late Color primary = const Color(0xFFF4C623);
  late Color secondary = const Color(0xFFFFA600);
  late Color tertiary = const Color(0xFFF4C623);
  late Color alternate = const Color(0xFFF6F6F6);
  late Color primaryText = const Color(0xFFFFFFFF);
  late Color secondaryText = const Color(0xFF95A1AC);
  late Color primaryBackground = const Color(0xFF141414);
  late Color secondaryBackground = const Color(0xFF14181B);
  late Color accent1 = const Color(0xFF1D2324);
  late Color accent2 = const Color(0xF9FFFFFF);
  late Color accent3 = const Color(0xFFF4C623);
  late Color accent4 = const Color(0xB2262D34);
  late Color success = const Color(0xFFF4C623);
  late Color warning = const Color(0xFFF9CF58);
  late Color error = const Color(0xFFFD2F3B);
  late Color info = const Color(0xFFFFFFFF);

  late Color colorBotonesSinPresionar = const Color(0xFFF4C623);
  late Color fondosPrincipales = const Color(0xFF141414);
  late Color fondosFields = const Color(0xFF3F4042);
  late Color textos = const Color(0xFFFFFFFF);
  late Color puntoA = const Color(0xFFF4C623);
  late Color puntoB = const Color(0xFFFFA600);
  late Color mensajeExito = const Color(0xFFF4C623);
  late Color mensajeError = const Color(0xFFFD2F3B);
  late Color colorBotonesSecundarios = const Color(0xFF262626);
  late Color bordeEnfocado = const Color(0xFFFFFFFF);
  late Color textosSecundarios = const Color(0xFFCCCCCC);
  late Color botonesOpcionesViaje = const Color(0xFF262626);
  late Color presionadoOpciones = const Color(0xFF373737);
  late Color etiquetaPlaca = const Color(0xFF3F4042);
  late Color textoPlaca = const Color(0xFFF9F9F9);
  late Color fondoEmergencia = const Color(0xFF262626);
  late Color categoriaSeleccionada = const Color(0x2C0674F0);
  late Color categoriaNoseleccionada = const Color(0xFF1C1C1C);
  late Color botonesPresionado = const Color(0xFFFFA600);
  late Color barraCarga = const Color(0xFFF4C623);
  late Color fondoCartera = const Color(0xFF191919);
  late Color fondoComision = const Color(0xFF262626);
  late Color fondoGanancia = const Color(0xFF262626);
  late Color fondoPendiente = const Color(0xFF262626);
  late Color fondoRecarga = const Color(0xFF262626);
  late Color iconoComision = const Color(0xFFCCCCCC);
  late Color iconoGanancia = const Color(0xFFCCCCCC);
  late Color iconoPendiente = const Color(0xFFCCCCCC);
  late Color iconoRecarga = const Color(0xFFCCCCCC);
  late Color gananciaDia = const Color(0xFF262626);
  late Color esperandoContenedor = const Color(0xFF262626);
  late Color esperandoTexto = const Color(0xFFCCCCCC);
  late Color tarjetaFondo = const Color(0xFF262626);
  late Color tarjetaIcono = const Color(0xA3F0F0F0);
  late Color conectarydesconectar = const Color(0xFF262626);
  late Color estrellas = const Color(0xFFF69E05);
  late Color colorFondoContacto = const Color(0xFF262626);
  late Color colorInicialContacto = const Color(0xFFFFFFFF);
  late Color separadoresPerfil = const Color(0xFF191919);
  late Color codigoSMS = const Color(0xFFFFFFFF);
  late Color botonFaltaInfo = const Color(0xFF1D2124);
  late Color botonCompletado = const Color(0xFF262626);
  late Color activoAdminCajon = const Color(0x160BE872);
  late Color activoTexto = const Color(0xFF018240);
  late Color pendienteAdminCajon = const Color(0x40FF6D3D);
  late Color pendienteTexto = const Color(0xFFFF602C);
  late Color suspendidoAdminCajon = const Color(0x17FF1220);
  late Color suspendidoTexto = const Color(0xFFFF1424);
  late Color fondoSideBarAdmin = const Color(0xFF191919);
  late Color circuloCarritoColor = const Color(0xFF262626);
  late Color mouseRegion = const Color(0xFF1E1E1E);
  late Color colorOscuroSideBarAdmin = const Color(0xFF6B6C66);
  late Color buscandoConductor = const Color(0x220292FC);
  late Color esperandoConductor = const Color(0x24FF9A00);
  late Color conductorLlego = const Color(0x2300FFAA);
  late Color conductorEnCamino = const Color(0x287500FF);
}

class FFDesignTokens {
  const FFDesignTokens(this.theme);
  final FlutterFlowTheme theme;
  FFSpacing get spacing => const FFSpacing();
  FFRadius get radius => const FFRadius();
  FFShadows get shadow => FFShadows(theme);
}

class FFSpacing {
  const FFSpacing();
  double get xs => 4.0;
  double get sm => 8.0;
  double get md => 16.0;
  double get lg => 24.0;
  double get xl => 32.0;
}

class FFRadius {
  const FFRadius();
  double get sm => 8.0;
  double get md => 16.0;
  double get lg => 24.0;
  double get full => 9999.0;
}

class FFShadows {
  const FFShadows(this.theme);
  final FlutterFlowTheme theme;
  BoxShadow get sm => const BoxShadow(
      blurRadius: 3.0,
      color: const Color(0x1A000000),
      offset: const Offset(0.0, 1.0),
      spreadRadius: 0.0);
  BoxShadow get md => const BoxShadow(
      blurRadius: 6.0,
      color: const Color(0x1A000000),
      offset: const Offset(0.0, 3.0),
      spreadRadius: 0.0);
  BoxShadow get lg => const BoxShadow(
      blurRadius: 15.0,
      color: const Color(0x1A000000),
      offset: const Offset(0.0, 8.0),
      spreadRadius: 0.0);
  BoxShadow get xl => const BoxShadow(
      blurRadius: 25.0,
      color: const Color(0x1A000000),
      offset: const Offset(0.0, 16.0),
      spreadRadius: 0.0);
}

extension TextStyleHelper on TextStyle {
  TextStyle override({
    TextStyle? font,
    String? fontFamily,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? letterSpacing,
    FontStyle? fontStyle,
    bool useGoogleFonts = false,
    TextDecoration? decoration,
    double? lineHeight,
    List<Shadow>? shadows,
    String? package,
  }) {
    if (useGoogleFonts && fontFamily != null && fontFamily.isNotEmpty) {
      font = GoogleFonts.getFont(fontFamily,
          fontWeight: fontWeight ?? this.fontWeight,
          fontStyle: fontStyle ?? this.fontStyle);
    }

    return font != null
        ? font.copyWith(
            color: color ?? this.color,
            fontSize: fontSize ?? this.fontSize,
            letterSpacing: letterSpacing ?? this.letterSpacing,
            fontWeight: fontWeight ?? this.fontWeight,
            fontStyle: fontStyle ?? this.fontStyle,
            decoration: decoration,
            height: lineHeight,
            shadows: shadows,
          )
        : copyWith(
            fontFamily: fontFamily,
            package: package,
            color: color,
            fontSize: fontSize,
            letterSpacing: letterSpacing,
            fontWeight: fontWeight,
            fontStyle: fontStyle,
            decoration: decoration,
            height: lineHeight,
            shadows: shadows,
          );
  }
}
