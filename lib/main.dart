import 'package:flutter/material.dart';
import 'config/theme/app_theme.dart';
import 'presentation/screens/home_screen.dart';

/// Punto de entrada principal de la aplicación RETECH.
void main() => runApp(const MyApp());
/// Clase principal que configura el entorno de la aplicación.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RETECH App',
      // Aplica la configuración de tema centralizada
      theme: AppTheme().getTheme(),
      // Define la pantalla de inicio
      home: const HomeScreen(),
    );
  }
}