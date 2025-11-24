# Conversor Multiherramienta PWA

Una Progressive Web App (PWA) en Flutter para conversión de unidades, monedas y formatos con funcionalidad offline.

## Características

- **Conversión de Unidades**: Longitud, peso, volumen, tiempo
- **Conversión de Monedas**: Con tasas de cambio pre-cargadas
- **Conversión de Formatos**: Base64, URI, Binario
- **Conversión de Temperatura**: Celsius, Fahrenheit, Kelvin
- **Modo Offline**: Funciona sin conexión a internet
- **Gráficas de Tendencias**: Visualización de conversiones (próximamente)
- **Progressive Web App**: Instalable en dispositivos

## Requisitos

- Flutter SDK 3.0.0 o superior
- Dart 3.0.0 o superior

## Instalación

1. Clona el repositorio
```bash
git clone <repository-url>
cd Pwa
```

2. Instala las dependencias
```bash
flutter pub get
```

3. Configura Firebase (opcional)
   - Crea un proyecto en [Firebase Console](https://console.firebase.google.com)
   - Reemplaza los valores en `lib/services/firebase_options.dart`
   - Ejecuta `flutterfire configure` si usas Firebase CLI

4. Ejecuta la aplicación
```bash
flutter run -d chrome
```

## Construir para Producción

### Web
```bash
flutter build web
```

Los archivos estarán en `build/web/`

### Desplegar
Puedes desplegar en:
- Firebase Hosting
- Netlify
- Vercel
- GitHub Pages

## Estructura del Proyecto

```
lib/
  ├── main.dart                 # Punto de entrada
  ├── models/                   # Modelos de datos
  ├── screens/                  # Pantallas
  │   ├── home_screen.dart
  │   └── converters/          # Convertidores
  ├── services/                # Servicios
  │   ├── firebase_service.dart
  │   └── local_storage_service.dart
  └── widgets/                # Widgets reutilizables

web/
  ├── index.html              # HTML principal
  ├── manifest.json          # PWA manifest
  └── service_worker.js     # Service worker
```

## Tecnologías Utilizadas

- **Flutter**: Framework de UI
- **Firebase**: Backend (opcional)
- **Firestore**: Base de datos en la nube
- **SharedPreferences**: Almacenamiento local
- **Provider/Riverpod**: Gestión de estado
- **fl_chart**: Gráficas

## Funcionalidades Offline

La aplicación incluye datos pre-cargados para funcionar sin conexión:

- Tasas de cambio básicas (USD, EUR, GBP, JPY, etc.)
- Factores de conversión de unidades
- Historial de conversiones guardado localmente

## Próximas Mejoras

- [ ] Integración con API de tasas de cambio en tiempo real
- [ ] Gráficas interactivas con fl_chart
- [ ] Más tipos de conversión (área, energía, etc.)
- [ ] Modo oscuro mejorado
- [ ] Exportar historial de conversiones

## Licencia

Este proyecto es de código abierto.








