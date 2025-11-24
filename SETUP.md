# Guía de Configuración - Conversor Multiherramienta

## Requisitos Previos

1. **Flutter SDK**: Asegúrate de tener Flutter instalado (versión 3.0.0 o superior)
   ```bash
   flutter --version
   ```

2. **Visual Studio Code** o **Android Studio** con extensiones de Flutter instaladas

## Configuración Inicial

### 1. Instalar Dependencias

```bash
flutter pub get
```

### 2. Configurar Firebase (Opcional)

#### Opción A: Usando Firebase CLI

1. Instala Firebase CLI:
```bash
npm install -g firebase-tools
```

2. Inicia sesión:
```bash
firebase login
```

3. Configura FlutterFire:
```bash
flutter pub global activate flutterfire_cli
flutterfire configure
```

4. Selecciona tu plataforma (Web)

#### Opción B: Configuración Manual

1. Ve a [Firebase Console](https://console.firebase.google.com/)
2. Crea un nuevo proyecto o selecciona uno existente
3. Agrega una app web
4. Copia la configuración a `lib/services/firebase_options.dart`

```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'TU_API_KEY',
  appId: 'TU_APP_ID',
  messagingSenderId: 'TU_SENDER_ID',
  projectId: 'TU_PROJECT_ID',
  authDomain: 'TU_PROJECT_ID.firebaseapp.com',
  storageBucket: 'TU_PROJECT_ID.appspot.com',
);
```

### 3. Preparar Assets

Crea las carpetas para íconos y datos:

```bash
mkdir -p assets/icons
mkdir -p assets/data
```

Los íconos necesarios están especificados en `web/manifest.json`.

## Ejecutar la Aplicación

### Desarrollo

```bash
# En Chrome (recomendado para PWA)
flutter run -d chrome

# Con hot reload activado
flutter run -d chrome --hot
```

### Construir para Producción

```bash
flutter build web
```

Los archivos compilados estarán en `build/web/`

### Probar Funcionalidad Offline

1. Construye la app:
```bash
flutter build web
```

2. Usa un servidor local:
```bash
cd build/web
python -m http.server 8000
```

3. Abre Chrome DevTools (F12)
4. Ve a la pestaña "Application" > "Service Workers"
5. Marca "Offline" para simular sin conexión

## Estructura de Carpetas

```
lib/
  ├── main.dart                    # Entry point
  ├── models/
  │   └── converter_models.dart    # Modelos de datos
  ├── screens/
  │   ├── home_screen.dart
  │   └── converters/             # Pantallas de conversión
  ├── services/
  │   ├── firebase_service.dart    # Servicio de Firebase
  │   ├── firebase_options.dart    # Configuración de Firebase
  │   └── local_storage_service.dart
  └── widgets/
      └── converter_card.dart

web/
  ├── index.html                   # HTML principal
  ├── manifest.json               # PWA manifest
  ├── service_worker.js           # Service worker
  └── styles.css                  # Estilos del install prompt
```

## Funcionalidades Implementadas

✅ **Convertidores**
- Unidades (longitud, peso, volumen, tiempo)
- Monedas (con tasas pre-cargadas)
- Formatos (Base64, URI, Binario)
- Temperatura

✅ **Modo Offline**
- Datos pre-cargados
- Almacenamiento local (SharedPreferences)
- Service Worker para caching

✅ **PWA**
- Manifest para instalación
- Service Worker para offline
- Responsive design
- Install prompt

✅ **Firebase Integration** (Opcional)
- Firestore para datos en la nube
- Sincronización de historial

## Próximos Pasos

1. **Gráficas Reales**: Integrar fl_chart para visualizar tendencias
2. **API de Monedas**: Conectar con API real de tasas de cambio
3. **Más Convertidores**: Agregar área, energía, velocidad, etc.
4. **Mejoras UI**: Animaciones y transiciones
5. **Testing**: Agregar tests unitarios y de integración

## Comandos Útiles

```bash
# Verificar la app
flutter analyze

# Limpiar build
flutter clean

# Actualizar dependencias
flutter pub upgrade

# Ver logs en tiempo real
flutter logs
```

## Solución de Problemas

### Error: Firebase no inicializa
- Verifica que `firebase_options.dart` tenga los valores correctos
- Asegúrate de que Firebase esté habilitado en tu proyecto

### La PWA no instala
- Verifica que el manifest.json tenga todos los íconos
- Asegúrate de estar usando HTTPS (o localhost)

### Modo offline no funciona
- Verifica que el service worker esté registrado
- Revisa la consola del navegador para errores

## Contacto y Soporte

Para preguntas o problemas, crea un issue en el repositorio.








