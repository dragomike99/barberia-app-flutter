import 'package:flutter/material.dart';

const Color _customOrange = Color(0xFFFFA500); // Un naranja vibrante
const Color _customDark = Color(0xFF333333);  // Un gris oscuro para fondos
const Color _customLightGrey = Color(0xFFF0F0F0); // Un gris claro para elementos
const Color _customWhite = Color(0xFFFFFFFF); // Blanco
const Color _customBlack = Color(0xFF000000); // Negro

const List<Color> _colorThemes = [
  _customOrange,
  _customDark,
  _customLightGrey,
  _customWhite,
  _customBlack,
  // Puedes añadir más colores aquí si quieres tener temas predefinidos
];

class AppTheme {
  final int selectedColor; // Para elegir un color principal de la lista

  AppTheme({this.selectedColor = 0})
      : assert(selectedColor >= 0 && selectedColor < _colorThemes.length,
            'Selected color must be between 0 and ${_colorThemes.length - 1}');

  ThemeData getTheme() => ThemeData(
        useMaterial3: true,
        colorSchemeSeed: _colorThemes[selectedColor],

        // Colores de la barra de aplicación
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: _customDark,
          foregroundColor: _customOrange, // Color del texto del título
          titleTextStyle: TextStyle(
            color: _customOrange,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        // Estilo de los botones elevados (ElevatedButton)
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: _customOrange, // Color de fondo del botón
            foregroundColor: _customWhite, // Color del texto del botón
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10), // Bordes redondeados
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            textStyle: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

      // ... código anterior

        cardTheme: const CardThemeData(
          color: _customWhite,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: const BorderRadius.all(Radius.circular(12)), // CAMBIO AQUÍ
          ),
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        ),

// ... resto del código

        // Estilo del texto
        textTheme: const TextTheme(
          headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: _customDark),
          headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: _customDark),
          headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: _customDark),
          titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: _customDark),
          titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: _customDark),
          bodyLarge: TextStyle(fontSize: 16, color: _customDark),
          bodyMedium: TextStyle(fontSize: 14, color: _customDark),
          labelLarge: TextStyle(fontSize: 16, color: _customWhite),
        ),

        // Color de fondo general de la aplicación
        scaffoldBackgroundColor: _customLightGrey,

        // Estilo del FloatingActionButton
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: _customOrange,
          foregroundColor: _customWhite,
        ),

        // Input Decoration Theme (para TextFormField)
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: _customWhite,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: _customOrange, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),
          hintStyle: const TextStyle(color: Colors.grey),
          contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
        ),
      );
}