# 💈 El Barbero Informático

¡Bienvenido a **El Barbero Informático**! Una aplicación móvil premium desarrollada con **Flutter** para la gestión de citas en barberías. El proyecto destaca por su diseño elegante en modo oscuro con acentos dorados y una arquitectura de software robusta y escalable.

---

## ✨ Características Principales

- **Flujo de Reserva Completo:** Selección de paquetes de servicios, elección de barbero preferido y gestión de fechas/horarios.
- **Gestión de Citas (CRUD):** Visualización de reservas próximas, con capacidad de edición y cancelación.
- **Interfaz Premium:** Diseño optimizado en **Dark Mode** para una experiencia de usuario moderna y profesional.
- **Navegación Intuitiva:** Menú lateral (Drawer) y accesos rápidos desde la pantalla de inicio.
- **Validación de Datos:** Formularios inteligentes para el registro de datos del cliente.

---

## 📸 Vista Previa (Screenshots)

| Splash Screen | Inicio | Selección de Servicios |
| :---: | :---: | :---: |
| <img src="screenshots/splash.png" width="200"> | <img src="screenshots/home.png" width="200"> | <img src="screenshots/servicios.png" width="200"> |

| Selección de Barbero | Fecha y Hora | Confirmación |
| :---: | :---: | :---: |
| <img src="screenshots/barberos.png" width="200"> | <img src="screenshots/calendario.png" width="200"> | <img src="screenshots/confirmacion.png" width="200"> |

| Datos del Cliente | Mis Reservas | Menú Lateral |
| :---: | :---: | :---: |
| <img src="screenshots/datos.png" width="200"> | <img src="screenshots/reservas.png" width="200"> | <img src="screenshots/menu.png" width="200"> |

---

## 🏗️ Arquitectura y Estructura

El proyecto está diseñado bajo los principios de **Clean Architecture**, asegurando un código desacoplado, testeable y fácil de mantener.

### Estructura de Carpetas:
```text
lib/
 ├── config/       # Rutas (AppRouter), Temas (AppTheme) y constantes globales.
 ├── data/         # Capa de datos: Modelos, Providers (API/Local) y Repositorios.
 ├── domain/       # Lógica de negocio: Casos de Uso (Use Cases).
 ├── presentation/ # Capa de UI: Screens, Widgets específicos y Providers de estado.
 └── utils/        # Funciones de ayuda, validadores y utilidades de fecha.

 Detalles Técnicos:

    Gestión de Estado: Implementada con Provider para una reactividad eficiente de la interfaz.

    Patrón Repositorio: Abstracción del origen de datos para facilitar futuras integraciones con APIs externas o bases de datos locales.

    Tematización Dinámica: Uso de ThemeData personalizado para mantener la consistencia del diseño Dark/Gold.


 🛠️Tecnologías Utilizadas

    Framework: Flutter

    Lenguaje: Dart

    Gestión de Estado: Provider / ChangeNotifier.

    Navegación: Rutas personalizadas y Drawer Navigation.

    Diseño: Material Design 3.


🚀Instalación y Uso:

    Clonar el repositorio:
    code Bash

    git clone https://github.com/tu-usuario/barberia_app.git

    Instalar dependencias:
    code Bash

    flutter pub get

    Ejecutar la aplicación:
    code Bash

    flutter run


🎬  Demo en Video



👤 Autor

Desarrollado por dragomike99

    LinkedIn: [tu-enlace-a-linkedin]

    GitHub: [https://github.com/tu-usuario]

    Este proyecto fue realizado como parte de mi portafolio de desarrollo móvil profesional.