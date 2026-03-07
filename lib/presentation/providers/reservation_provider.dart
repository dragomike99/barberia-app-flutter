import 'package:flutter/material.dart';
import '../../data/models/reservation.dart';

class ReservationProvider extends ChangeNotifier {
  // Lista privada de reservas
  final List<Reservation> _reservations = [];

  // Getter para que las pantallas puedan leer la lista
  List<Reservation> get reservations => _reservations;

  // --- FUNCIÓN 1: AGREGAR ---
// Modifica la función addReservation para que acepte serviceName
  void addReservation(DateTime date, String time, String serviceName) { // <--- Agrega el parámetro
    final newReservation = Reservation(
      id: DateTime.now().toString(),
      date: date,
      time: time,
      serviceName: serviceName, // <--- Guárdalo
    );
    
    _reservations.add(newReservation);
    notifyListeners();
  }

  // --- FUNCIÓN 2: ELIMINAR (Debe estar fuera de la función de agregar) ---
  void removeReservation(String id) {
    _reservations.removeWhere((item) => item.id == id);
    
    // Avisamos a la pantalla que actualice la lista visualmente
    notifyListeners(); 
  }
}