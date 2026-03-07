import 'package:flutter/material.dart';
import '../../../config/app_router.dart';

class ServiceSelectionScreen extends StatelessWidget {
  const ServiceSelectionScreen({super.key});

  // Lista de servicios
  final List<Map<String, dynamic>> services = const [
    {'name': 'Corte de Cabello', 'price': '\$15.00', 'icon': Icons.content_cut},
    {'name': 'Afeitado de Barba', 'price': '\$10.00', 'icon': Icons.face},
    {'name': 'Corte + Barba', 'price': '\$22.00', 'icon': Icons.person},
    {'name': 'Perfilado de Cejas', 'price': '\$8.00', 'icon': Icons.remove_red_eye},
    {'name': 'Mascarilla Facial', 'price': '\$12.00', 'icon': Icons.spa},
    {'name': 'Tinte de Cabello', 'price': '\$30.00', 'icon': Icons.palette},
    {'name': 'Lavado Premium', 'price': '\$5.00', 'icon': Icons.water_drop},
    {'name': 'Corte Infantil', 'price': '\$12.00', 'icon': Icons.child_care},
  ];

  @override
  Widget build(BuildContext context) {
    // --- 1. MEDIA QUERY: Detectar el ancho de la pantalla actual ---
    double screenWidth = MediaQuery.of(context).size.width;

    // --- 2. LÓGICA RESPONSIVE ---
    // Si la pantalla es ancha (> 600px, ej. Tablet o Horizontal), usamos 4 columnas.
    // Si es pequeña (Celular vertical), usamos 2 columnas.
    int crossAxisCount = screenWidth > 600 ? 4 : 2;
    
    // Ajustamos la proporción (aspectRatio) para que se vean bien en ambos tamaños
    // 1.0 hace la tarjeta cuadrada (Tablet), 0.85 la hace un poco más alta (Celular)
    double childAspectRatio = screenWidth > 600 ? 1.0 : 0.85;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nuestros Servicios'),
      ),
      // Usamos Center y ConstrainedBox para que en pantallas GIGANTES (PC/Web)
      // el contenido no se estire de borde a borde, sino que tenga un máximo.
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000), // Ancho máximo permitido
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: GridView.builder(
              itemCount: services.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount, // <--- AQUÍ USAMOS LA VARIABLE DINÁMICA
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: childAspectRatio, // <--- AQUÍ TAMBIÉN
              ),
              itemBuilder: (context, index) {
                final service = services[index];
                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(15),
                    onTap: () {
                      // Navegación enviando el nombre del servicio
                      Navigator.pushNamed(
                        context, 
                        AppRouter.reservationDate,
                        arguments: service['name']
                      );
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Círculo con icono
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primaryContainer,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            service['icon'], 
                            size: 35,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 15),
                        
                        // Nombre del servicio
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: Text(
                            service['name'],
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 16, 
                              fontWeight: FontWeight.bold
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(height: 5),
                        
                        // Precio
                        Text(
                          service['price'],
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontWeight: FontWeight.w500
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}