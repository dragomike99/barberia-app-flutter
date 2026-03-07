import 'package:flutter/material.dart';
import 'package:barberia_app/config/theme/app_theme.dart';
import 'package:barberia_app/presentation/screens/home/home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Barbería App',
      debugShowCheckedModeBanner: false, // Quita el banner de debug
      theme: AppTheme().getTheme(), // Aplicamos el tema que definiremos
      home: const HomeScreen(), // La pantalla de inicio será la primera
    );
  }
}