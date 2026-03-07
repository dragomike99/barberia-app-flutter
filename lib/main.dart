import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // <--- Importante

import 'config/app_router.dart';
import 'presentation/providers/reservation_provider.dart'; // Importa tu provider

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Envolvemos la app en un MultiProvider para gestionar el estado
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ReservationProvider()),
      ],
      child: MaterialApp(
        title: 'Barbería El León',
        debugShowCheckedModeBanner: false,
        initialRoute: AppRouter.home,
        routes: AppRouter.getRoutes(),
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
          useMaterial3: true,
        ),
      ),
    );
  }
}