import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; 
import '../../providers/reservation_provider.dart'; 

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. RECIBIR LOS ARGUMENTOS (Fecha, Hora y NOMBRE DEL SERVICIO)
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final DateTime date = args['date'];
    final String time = args['time'];
    final String serviceName = args['serviceName']; // <--- RECIBIMOS EL NOMBRE

    // Formatear fecha manualmente
    final String dateString = "${date.day}/${date.month}/${date.year}";

    return Scaffold(
      appBar: AppBar(title: const Text('Confirmar Reserva')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            
            // --- TARJETA DE RESUMEN ---
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    const Text(
                      'Resumen de tu Cita',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                    const Divider(height: 30),
                    
                    // Fila de Servicio (NUEVA)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.cut, color: Colors.orange),
                            SizedBox(width: 10),
                            Text('Servicio:', style: TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Text(serviceName, style: const TextStyle(fontSize: 16)), // mostramos el nombre
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Fila de Fecha
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.calendar_today, color: Colors.orange),
                            SizedBox(width: 10),
                            Text('Fecha:', style: TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Text(dateString, style: const TextStyle(fontSize: 16)),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Fila de Hora
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.access_time, color: Colors.orange),
                            SizedBox(width: 10),
                            Text('Hora:', style: TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Text(time, style: const TextStyle(fontSize: 16)),
                      ],
                    ),
                    
                    const Divider(height: 30),
                    const Text(
                      'Total a pagar: \$15.00', 
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
                    ),
                  ],
                ),
              ),
            ),
            
            const Spacer(),

            // --- BOTÓN CONFIRMAR FINAL ---
            ElevatedButton(
              onPressed: () {
                // GUARDAR EN EL PROVIDER (Pasando los 3 datos)
                Provider.of<ReservationProvider>(context, listen: false)
                    .addReservation(date, time, serviceName); // <--- Enviamos serviceName
                
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('¡Reserva agendada exitosamente!'),
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 2),
                  )
                );
                
                Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('CONFIRMAR Y AGENDAR', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}