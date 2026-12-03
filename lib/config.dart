import 'package:flutter/material.dart';
// IDENTIDADE VISUAL VICEPOINT — neon-tropical / Vice City Sunset.
const nomeApp = 'VICEPOINT.';
const logo = 'assets/images/logo.png';
const descricao = 'Your Personal Vice-Inspired Game Archive.';
const slogan = 'Every mission leaves a trace.';

// Paleta de cores
const Color midnightAsphalt = Color(0xFF0F0C15); // fundo principal
const Color viceCharcoal = Color(0xFF1B1626);    // cards, modais, superfícies elevadas
const Color leonidaSand = Color(0xFFF5F1EB);     // texto principal
const Color hazeLilac = Color(0xFFA39BA8);       // textos secundários
const Color neonGrid = Color(0xFF322942);        // bordas, divisores
const Color sunsetMagenta = Color(0xFFFF3B8D);   // destaques, botões, estrelas
const Color leonidaSunset = Color(0xFFFF9E44);   // gráficos e badges
const Color electricCyan = Color(0xFF00E5FF);    // gráficos e badges

String leonidaSandHex() => '#F5F1EB';
String sunsetMagentaHex() => '#FF3B8D';

// Shims de compatibilidade com o template original (remover nas etapas seguintes).
const Color corPrincipal = sunsetMagenta;
String dinheiro(double valor) => 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';

ThemeData temaVicepoint() => ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  scaffoldBackgroundColor: midnightAsphalt,
  colorScheme: const ColorScheme.dark(
    surface: viceCharcoal,
    onSurface: leonidaSand,
    primary: sunsetMagenta,
    onPrimary: leonidaSand,
    secondary: hazeLilac,
    onSecondary: midnightAsphalt,
    error: sunsetMagenta,
    outline: neonGrid,
  ),
  textTheme: const TextTheme(
    displayLarge: TextStyle(color: leonidaSand, fontWeight: FontWeight.w700),
    headlineMedium: TextStyle(color: leonidaSand, fontWeight: FontWeight.w700),
    titleLarge: TextStyle(color: leonidaSand, fontWeight: FontWeight.w600),
    bodyLarge: TextStyle(color: leonidaSand),
    bodyMedium: TextStyle(color: hazeLilac),
    labelLarge: TextStyle(color: sunsetMagenta, fontWeight: FontWeight.w600),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: sunsetMagenta,
      foregroundColor: leonidaSand,
      textStyle: const TextStyle( fontWeight: FontWeight.w600),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: sunsetMagenta,
      side: const BorderSide(color: sunsetMagenta),
      textStyle: const TextStyle( fontWeight: FontWeight.w600),
    ),
  ),
  inputDecorationTheme: const InputDecorationTheme(
    filled: true,
    fillColor: viceCharcoal,
    border: OutlineInputBorder(borderSide: BorderSide(color: neonGrid)),
    enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: neonGrid)),
    focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: sunsetMagenta)),
    labelStyle: TextStyle( color: hazeLilac),
  ),
  cardTheme: const CardThemeData(
    color: viceCharcoal,
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12)), side: BorderSide(color: neonGrid)),
  ),
);
