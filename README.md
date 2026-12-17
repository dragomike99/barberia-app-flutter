# 💈 EL BARBERO INFORMÁTICO

¡Bienvenido a **El Barbero Informático**! Una aplicación móvil premium desarrollada con **Flutter** para la gestión de citas en barberías. El proyecto destaca por su diseño elegante en modo oscuro con acentos dorados y una arquitectura de software robusta y escalable.

---

## ✨ CARACTERÍSTICAS PRINCIPALES

- **Flujo de Reserva Completo:** Selección de paquetes de servicios, elección de barbero preferido y gestión de fechas/horarios.
- **Gestión de Citas (CRUD):** Visualización de reservas próximas, con capacidad de edición y cancelación.
- **Interfaz Premium:** Diseño optimizado en **Dark Mode** para una experiencia de usuario moderna y profesional.
- **Navegación Intuitiva:** Menú lateral (Drawer) y accesos rápidos desde la pantalla de inicio.
- **Validación de Datos:** Formularios inteligentes para el registro de datos del cliente.

---

## 📸 VISTA PREVIA (SCREENSHOTS)

| Splash Screen | Inicio | Selección de Servicios |
| :---: | :---: | :---: |
| <img src="assets/screenshots/splash.png" width="220"> | <img src="assets/screenshots/home.png" width="220"> | <img src="assets/screenshots/servicios.png" width="220"> |

| Selección de Barbero | Fecha y Hora | Confirmación |
| :---: | :---: | :---: |
| <img src="assets/screenshots/barberos.png" width="220"> | <img src="assets/screenshots/calendario.png" width="220"> | <img src="assets/screenshots/confirmacion.png" width="220"> |

| Datos del Cliente | Mis Reservas | Menú Lateral |
| :---: | :---: | :---: |
| <img src="assets/screenshots/datos.png" width="220"> | <img src="assets/screenshots/reservas.png" width="220"> | <img src="assets/screenshots/menu.png" width="220"> |

---

## 🏗️ ARQUITECTURA Y ESTRUCTURA

> El proyecto está diseñado bajo los principios de **Clean Architecture**, asegurando un código desacoplado, testeable y fácil de mantener.

### 📂 Organización de Carpetas:
```text
lib/
 ├── config/       # Rutas (AppRouter), Temas (AppTheme) y constantes globales.
 ├── data/         # Capa de datos: Modelos, Providers (API/Local) y Repositorios.
 ├── domain/       # Lógica de negocio pura: Casos de Uso (Use Cases).
 ├── presentation/ # Capa de UI: Screens, Widgets específicos y Providers de estado.
 └── utils/        # Funciones de ayuda, validadores y utilidades de fecha.

 🧠 Detalles Técnicos:

    Gestión de Estado: Implementada con Provider para una reactividad eficiente de la interfaz.

    Patrón Repositorio: Abstracción del origen de datos para facilitar futuras integraciones con APIs externas o bases de datos locales.

    Tematización Dinámica: Uso de ThemeData personalizado para mantener la consistencia del diseño Dark/Gold.


    🛠️ TECNOLOGÍAS UTILIZADAS

    Framework: Flutter

    Lenguaje: Dart

    Gestión de Estado: Provider / ChangeNotifier.

    Navegación: Rutas personalizadas y Drawer Navigation.

    Diseño: Material Design 3.

    🚀 INSTALACIÓN Y USO

    1. Clonar el repositorio:
    git clone https://github.com/dragomike99/barberia-app-flutter.git

    2.Instalar dependencias:
    flutter pub get

    3.Ejecutar la aplicación:
    flutter run

     🎬DEMO EN VIDEO

    Nota: Puedes ver la fluidez de las animaciones y el proceso de reserva aquí:
    (Para visualizar el video, arrastra tu archivo .mp4 aquí editando desde la web de GitHub)


    👤 AUTOR

    Desarrollado por dragomike99

    LinkedIn: Miguel Angel Ponce Galindo

    GitHub: dragomike99

    Este proyecto fue realizado como parte de mi portafolio de desarrollo móvil profesional.

---

## 📄 LICENCIA

Este proyecto está bajo la **Licencia Pública General de GNU v3.0 (GPL-3.0)**. Consulta el archivo [`LICENSE`](LICENSE) para el texto completo.

Copyright (C) 2026 dragomike99.

Este programa es software libre: puedes redistribuirlo y/o modificarlo bajo los términos de la GNU General Public License publicada por la Free Software Foundation, ya sea la versión 3 de la Licencia, o (a tu opción) cualquier versión posterior.

Este programa se distribuye con la esperanza de que sea útil, pero SIN NINGUNA GARANTÍA; incluso sin la garantía implícita de COMERCIABILIDAD o IDONEIDAD PARA UN PROPÓSITO PARTICULAR. Véase la GNU General Public License para más detalles.