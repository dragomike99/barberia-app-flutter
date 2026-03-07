import 'package:flutter/material.dart';

// --- IMPORTS DE PANTALLAS ---
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/services/service_selection_screen.dart';
import '../../presentation/screens/reservation/date_time_selection_screen.dart';
import '../../presentation/screens/reservation/confirmation_screen.dart';
import '../../presentation/screens/my_reservations/my_reservations_screen.dart';
import '../../presentation/screens/profile/profile_screen.dart'; // Importamos la nueva pantalla

class AppRouter {
  // --- DEFINICIÓN DE NOMBRES DE RUTAS (CONSTANTES) ---
  static const String home = '/';
  static const String services = '/services';
  static const String reservationDate = '/reservation_date';
  static const String confirmation = '/confirmation';
  static const String myReservations = '/my_reservations';
  static const String profile = '/profile'; // <--- Nueva constante para el perfil

  // --- MAPA DE RUTAS ---
  static Map<String, WidgetBuilder> getRoutes() {
    return {
      home: (context) => const HomeScreen(),
      services: (context) => const ServiceSelectionScreen(),
      reservationDate: (context) => const DateTimeSelectionScreen(),
      confirmation: (context) => const ConfirmationScreen(),
      myReservations: (context) => const MyReservationsScreen(),
      profile: (context) => const ProfileScreen(), // <--- Conectamos la ruta con la pantalla
    };
  }
}