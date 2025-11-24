# Guía de Despliegue - Conversor Multiherramienta

## 🚀 Opción 1: Firebase Hosting (Recomendado)

### Paso 1: Construir la aplicación
```bash
flutter build web --release
```

### Paso 2: Instalar Firebase CLI
```bash
npm install -g firebase-tools
```

### Paso 3: Iniciar sesión
```bash
firebase login
```

### Paso 4: Inicializar Firebase Hosting
```bash
firebase init hosting
```
Selecciona:
- ✅ Use an existing project (o crea uno nuevo)
- Public directory: `build/web`
- Configure as a single-page app: ✅ Yes
- Set up automatic builds: ❌ No

### Paso 5: Desplegar
```bash
flutter build web --release
firebase deploy --only hosting
```

### Paso 6: ¡Listo! 🎉
Tu app estará en: `https://tu-proyecto-id.web.app`

---

## ⚡ Opción 2: Vercel (Más Rápido)

### Paso 1: Instalar Vercel CLI
```bash
npm install -g vercel
```

### Paso 2: Construir
```bash
flutter build web --release
```

### Paso 3: Desplegar
```bash
cd build/web
vercel --prod
```

**O conecta tu repositorio GitHub a Vercel para despliegues automáticos**

---

## 🌐 Opción 3: Netlify (Más Fácil)

### Método 1: Arrastrar y Soltar
1. Ve a [netlify.com](https://netlify.com)
2. Construye: `flutter build web --release`
3. Arrastra la carpeta `build/web` a Netlify
4. ¡Listo!

### Método 2: Con CLI
```bash
npm install -g netlify-cli
flutter build web --release
cd build/web
netlify deploy --prod
```

---

## 📦 Opción 4: GitHub Pages (Gratis)

### Paso 1: Construir con base-href
```bash
flutter build web --release --base-href "/nombre-repositorio/"
```

### Paso 2: Subir carpeta build/web a la rama gh-pages
O usa GitHub Actions para automatizar (ver DEPLOY.md completo)

---

## ⚙️ Configuración Rápida Firebase Hosting

Ya he creado `firebase.json` para ti. Solo necesitas:

1. **Editar `.firebaserc`** y cambiar `your-project-id` por tu ID de proyecto
2. Ejecutar:
```bash
firebase init hosting
firebase deploy
```

---

## ✅ Verificar PWA después del despliegue

1. Abre tu app en el navegador
2. Verifica en DevTools > Application > Manifest
3. Prueba instalar como PWA
4. Prueba modo offline

---

## 🔧 Solución de Problemas

**PWA no instala:**
- Verifica HTTPS (todos los hosts lo tienen)
- Revisa manifest.json accesible
- Verifica íconos

**Service Worker no funciona:**
- Revisa consola del navegador
- Verifica ruta correcta en index.html

---

## 💡 Recomendación Final

**Para comenzar rápido:** Usa **Firebase Hosting** porque:
- ✅ Ya tienes Firebase configurado
- ✅ Es gratuito
- ✅ HTTPS automático
- ✅ Fácil de configurar
- ✅ Dominio `.web.app` incluido

¡Tu app estará en línea en menos de 5 minutos! 🚀


