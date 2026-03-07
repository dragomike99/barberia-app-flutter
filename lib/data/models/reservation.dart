class Reservation {
  final String id;
  final DateTime date;
  final String time;
  final String serviceName; // <--- NUEVO CAMPO
  final String status;

  Reservation({
    required this.id,
    required this.date,
    required this.time,
    required this.serviceName, // <--- Requerido
    this.status = 'Confirmada',
  });
}