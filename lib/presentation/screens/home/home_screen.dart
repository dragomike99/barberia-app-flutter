import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import '../../../config/app_router.dart';
import '../../common/widgets/side_menu.dart'; 

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentCarouselIndex = 0;
  int _currentIndex = 0;

  final List<Map<String, String>> _carouselItems = [
    {'url': 'https://images.unsplash.com/photo-1503951914875-452162b0f3f1?auto=format&fit=crop&q=80&w=800', 'title': 'Expertos en Estilo'},
    {'url': 'https://images.unsplash.com/photo-1585747860715-2ba37e788b70?auto=format&fit=crop&q=80&w=800', 'title': 'Ambiente Clásico'},
    {'url': 'https://images.unsplash.com/photo-1621605815971-fbc98d665033?auto=format&fit=crop&q=80&w=800', 'title': 'Productos de Calidad'},
    {'url': 'https://images.unsplash.com/photo-1599351431202-0e671379f1a9?auto=format&fit=crop&q=80&w=800', 'title': 'Cuidado Premium'}
  ];

  final List<Map<String, dynamic>> _popularServices = [
    {'icon': Icons.cut, 'name': 'Corte Cabello'},
    {'icon': Icons.content_cut, 'name': 'Barba'},
    {'icon': Icons.dry_cleaning, 'name': 'Lavado'},
    {'icon': Icons.face, 'name': 'Afeitado'},
    {'icon': Icons.straighten, 'name': 'Alisado'},
  ];

  void _navigateTo(String routeName, {Object? arguments}) {
    Navigator.pushNamed(context, routeName, arguments: arguments);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideMenu(), 
      appBar: AppBar(
        title: const Text('Barbería El León'),
        actions: [
          IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
        ],
      ),
      
      // --- 1. LAYOUT BUILDER ---
      // Nos da las dimensiones exactas disponibles para dibujar
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Si el ancho es mayor a 600 (Tablet), hacemos el carrusel más alto
          double carouselHeight = constraints.maxWidth > 600 ? 350.0 : 200.0;
          // Si es tablet, mostramos más parte de la imagen vecina
          double viewportFraction = constraints.maxWidth > 600 ? 0.6 : 0.8;

          return Center(
            // --- 2. RESTRICCIÓN DE ANCHO ---
            // Evita que en pantallas muy anchas el contenido se estire demasiado
            child: Container(
              constraints: const BoxConstraints(maxWidth: 800),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    // --- CARRUSEL ADAPTATIVO ---
                    CarouselSlider(
                      options: CarouselOptions(
                        height: carouselHeight, // Altura dinámica
                        autoPlay: true,
                        enlargeCenterPage: true,
                        aspectRatio: 16 / 9,
                        viewportFraction: viewportFraction, // Ancho dinámico
                        onPageChanged: (index, reason) {
                          setState(() {
                            _currentCarouselIndex = index;
                          });
                        },
                      ),
                      items: _carouselItems.map((item) {
                        return Builder(
                          builder: (BuildContext context) {
                            return Container(
                              width: MediaQuery.of(context).size.width,
                              margin: const EdgeInsets.symmetric(horizontal: 5.0),
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.network(
                                      item['url']!,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey),
                                    ),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 15,
                                    left: 15,
                                    right: 15,
                                    child: Text(
                                      item['title']!,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18.0,
                                        fontWeight: FontWeight.bold,
                                        shadows: [Shadow(blurRadius: 5.0, color: Colors.black)],
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 10),
                    DotsIndicator(
                      dotsCount: _carouselItems.length,
                      position: _currentCarouselIndex,
                      decorator: DotsDecorator(
                        color: Colors.grey,
                        activeColor: Theme.of(context).colorScheme.primary,
                        size: const Size.square(9.0),
                        activeSize: const Size(18.0, 9.0),
                        activeShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0)),
                      ),
                    ),
                    const SizedBox(height: 25),

                    // --- BOTÓN RESERVAR ---
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            _navigateTo(AppRouter.reservationDate, arguments: 'Servicio General');
                          },
                          icon: const Icon(Icons.calendar_month, size: 28),
                          label: const Text('RESERVAR AHORA', style: TextStyle(fontSize: 20)),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // --- SERVICIOS POPULARES ---
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Servicios Populares', style: Theme.of(context).textTheme.titleLarge),
                          TextButton(
                            onPressed: () => _navigateTo(AppRouter.services),
                            child: const Text("Ver todos")
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),
                    
                    // Aquí podríamos usar LayoutBuilder también para mostrar más items si es tablet,
                    // pero el ListView horizontal funciona bien en responsive por defecto.
                    SizedBox(
                      height: 110,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        itemCount: _popularServices.length,
                        itemBuilder: (context, index) {
                          final service = _popularServices[index];
                          return Container(
                            width: 90,
                            margin: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Column(
                              children: [
                                FloatingActionButton(
                                  heroTag: 'service_$index',
                                  onPressed: () => _navigateTo(
                                    AppRouter.reservationDate, 
                                    arguments: service['name']
                                  ),
                                  backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
                                  foregroundColor: Theme.of(context).colorScheme.primary,
                                  elevation: 2,
                                  child: Icon(service['icon'], size: 30),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  service['name'],
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.bodySmall,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          );
        }
      ),

      // --- BARRA INFERIOR ---
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
            switch (index) {
              case 0: break;
              case 1: _navigateTo(AppRouter.myReservations); break;
              case 2: _navigateTo(AppRouter.services); break;
              case 3: _navigateTo(AppRouter.profile); break;
            }
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Reservas'),
          BottomNavigationBarItem(icon: Icon(Icons.content_cut), label: 'Servicios'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}