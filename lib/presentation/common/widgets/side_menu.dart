import 'package:flutter/material.dart';
import '../../../config/app_router.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // --- ENCABEZADO DEL MENÚ (Header) ---
          UserAccountsDrawerHeader(
            accountName: const Text(
              "Carlos Cliente",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            accountEmail: const Text("carlos@email.com"),
            currentAccountPicture: CircleAvatar(
              child: ClipOval(
                child: Image.network(
                  'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?auto=format&fit=crop&q=80&w=200',
                  fit: BoxFit.cover,
                  width: 90,
                  height: 90,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.person),
                ),
              ),
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary, // Color naranja del tema
              image: const DecorationImage(
                image: NetworkImage(
                  'https://images.unsplash.com/photo-1503951914875-452162b0f3f1?auto=format&fit=crop&q=80&w=800', // Fondo estilo barbería
                ),
                fit: BoxFit.cover,
                opacity: 0.4, // Un poco transparente para leer el texto
              ),
            ),
          ),

          // --- OPCIONES DE NAVEGACIÓN ---
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text('Inicio'),
            onTap: () {
              // Cerramos el menú y vamos a Home (aunque ya estamos ahí)
              Navigator.pop(context); 
            },
          ),
          ListTile(
            leading: const Icon(Icons.calendar_month_outlined),
            title: const Text('Mis Reservas'),
            onTap: () {
              Navigator.pop(context); // Cerrar menú
              Navigator.pushNamed(context, AppRouter.myReservations);
            },
          ),
          ListTile(
            leading: const Icon(Icons.content_cut_outlined),
            title: const Text('Servicios'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRouter.services);
            },
          ),
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: const Text('Mi Perfil'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRouter.profile);
            },
          ),

          const Divider(), // Línea divisoria

          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Acerca de'),
            onTap: () {
              Navigator.pop(context);
              showAboutDialog(
                context: context,
                applicationName: 'Barbería El León',
                applicationVersion: '1.0.0',
                applicationLegalese: '© 2025 BarberApp Inc.',
                children: [const Text("La mejor app para gestionar tu estilo.")],
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Cerrar Sesión', style: TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.pop(context);
              // Aquí iría la lógica de logout
            },
          ),
        ],
      ),
    );
  }
}