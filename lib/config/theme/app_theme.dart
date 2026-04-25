import 'package:flutter/material.dart';

/// Clase encargada de centralizar la identidad visual de la aplicación.
class AppTheme {
  /// Retorna un objeto [ThemeData] con la paleta de colores y estilos de RETECH.
  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    // Color personailzado
    colorSchemeSeed: const Color.fromARGB(255, 23, 73, 167), // Verde RETECH
    appBarTheme: const AppBarTheme(
      centerTitle: true,
    ),
  );
}