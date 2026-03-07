import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/reservation_provider.dart';

class MyReservationsScreen extends StatelessWidget {
  const MyReservationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reservationProvider = Provider.of<ReservationProvider>(context);
    final reservations = reservationProvider.reservations;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Reservas'),
      ),
      body: reservations.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.calendar_today_outlined, size: 60, color: Colors.grey),
                  SizedBox(height: 10),
                  Text('Aún no tienes reservas.', style: TextStyle(color: Colors.grey)),
                ],
              ),
            )
          : ListView.builder(
              itemCount: reservations.length,
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final reservation = reservations.reversed.toList()[index];
                
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                          leading: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.orange.shade100,
                              borderRadius: BorderRadius.circular(8)
                            ),
                            child: const Icon(Icons.content_cut, color: Colors.orange),
                          ),
                          // --- AQUÍ EL CAMBIO: Título dinámico ---
                          title: Text(
                            reservation.serviceName, // <--- Muestra "Corte", "Barba", etc.
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            '${reservation.date.day}/${reservation.date.month}/${reservation.date.year} - ${reservation.time}',
                            style: TextStyle(color: Colors.grey[700]),
                          ),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.green.shade100,
                              borderRadius: BorderRadius.circular(12)
                            ),
                            child: Text(
                              reservation.status,
                              style: TextStyle(color: Colors.green.shade800, fontSize: 12),
                            ),
                          ),
                        ),
                        const Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton.icon(
                              onPressed: () {
                                reservationProvider.removeReservation(reservation.id);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Reserva cancelada'),
                                    duration: Duration(seconds: 1),
                                    backgroundColor: Colors.redAccent,
                                  )
                                );
                              },
                              icon: const Icon(Icons.delete_outline, color: Colors.red),
                              label: const Text('Cancelar Cita', style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}