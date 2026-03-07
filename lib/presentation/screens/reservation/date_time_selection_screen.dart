import 'package:flutter/material.dart';
import '../../../config/app_router.dart';

class DateTimeSelectionScreen extends StatefulWidget {
  const DateTimeSelectionScreen({super.key});

  @override
  State<DateTimeSelectionScreen> createState() => _DateTimeSelectionScreenState();
}

class _DateTimeSelectionScreenState extends State<DateTimeSelectionScreen> {
  DateTime _selectedDate = DateTime.now();
  String? _selectedTime;

  // Lista de horas disponibles (Simulada)
  final List<String> _availableHours = [
    '09:00 AM', '09:30 AM', '10:00 AM', '10:30 AM', 
    '11:00 AM', '02:00 PM', '02:30 PM', '03:00 PM', 
    '04:00 PM', '05:00 PM'
  ];

  @override
  Widget build(BuildContext context) {
    // 1. RECIBIR EL ARGUMENTO (Nombre del servicio)
    // Si no viene nada (null), usamos 'Servicio General' por defecto
    final serviceName = ModalRoute.of(context)?.settings.arguments as String? ?? 'Servicio General';

    return Scaffold(
      appBar: AppBar(
        // Mostramos qué servicio se está reservando en el título
        title: Text('Reservar: $serviceName', style: const TextStyle(fontSize: 18)),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. SELECCIÓN DE FECHA (Calendario Nativo) ---
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text('1. Selecciona la fecha', 
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)
                ]
              ),
              child: CalendarDatePicker(
                initialDate: _selectedDate,
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 30)),
                onDateChanged: (newDate) {
                  setState(() {
                    _selectedDate = newDate;
                    // Resetear hora al cambiar fecha para obligar a elegir de nuevo
                    _selectedTime = null; 
                  });
                },
              ),
            ),
            
            const SizedBox(height: 20),

            // --- 2. SELECCIÓN DE HORA ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text('2. Selecciona la hora', 
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)
              ),
            ),
            const SizedBox(height: 10),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: _availableHours.map((time) {
                  final isSelected = _selectedTime == time;
                  return ChoiceChip(
                    label: Text(time),
                    selected: isSelected,
                    selectedColor: Theme.of(context).colorScheme.primary,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    onSelected: (selected) {
                      setState(() {
                        _selectedTime = selected ? time : null;
                      });
                    },
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
      
      // --- BOTÓN FLOTANTE PARA CONTINUAR ---
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: const Offset(0, -2))]
        ),
        child: ElevatedButton(
          // Si _selectedTime es null, el botón se desactiva
          onPressed: _selectedTime != null 
            ? () {
                // AQUÍ ESTÁ EL CAMBIO CLAVE:
                // Enviamos fecha, hora Y el nombre del servicio a la siguiente pantalla
                Navigator.pushNamed(
                  context, 
                  AppRouter.confirmation,
                  arguments: {
                    'date': _selectedDate,
                    'time': _selectedTime,
                    'serviceName': serviceName, // <--- ¡AQUÍ LO ENVIAMOS!
                  }
                );
              }
            : null,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            minimumSize: const Size(double.infinity, 50),
          ),
          child: const Text('CONTINUAR', style: TextStyle(fontSize: 18)),
        ),
      ),
    );
  }
}