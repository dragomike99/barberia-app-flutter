import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Perfil'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            // --- FOTO DE PERFIL ---
            Center(
              child: Stack(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      shape: BoxShape.circle,
                      image: const DecorationImage(
                        image: NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?auto=format&fit=crop&q=80&w=200'),
                        fit: BoxFit.cover,
                      ),
                      border: Border.all(color: Colors.orange, width: 3),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.edit, color: Colors.white, size: 20),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 15),
            
            // --- NOMBRE DEL USUARIO ---
            const Text(
              "Carlos Cliente",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              "carlos@email.com",
              style: TextStyle(color: Colors.grey),
            ),
            
            const SizedBox(height: 30),

            // --- MENU DE OPCIONES ---
            _ProfileOption(
              icon: Icons.person_outline,
              text: 'Editar Datos Personales',
              onTap: () {},
            ),
            _ProfileOption(
              icon: Icons.payment,
              text: 'Métodos de Pago',
              onTap: () {},
            ),
            _ProfileOption(
              icon: Icons.notifications_outlined,
              text: 'Notificaciones',
              onTap: () {},
            ),
            _ProfileOption(
              icon: Icons.security,
              text: 'Privacidad y Seguridad',
              onTap: () {},
            ),
            
            const SizedBox(height: 20),
            
            // --- BOTÓN CERRAR SESIÓN ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                     // Aquí iría la lógica de logout
                     ScaffoldMessenger.of(context).showSnackBar(
                       const SnackBar(content: Text("Cerrando sesión..."))
                     );
                  },
                  icon: const Icon(Icons.logout, color: Colors.red),
                  label: const Text("Cerrar Sesión", style: TextStyle(color: Colors.red)),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.red),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

// Widget auxiliar para no repetir código en las opciones
class _ProfileOption extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  const _ProfileOption({
    required this.icon,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.orange.shade50,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.orange),
      ),
      title: Text(text, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }
}