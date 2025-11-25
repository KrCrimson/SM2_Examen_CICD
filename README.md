# Informe de Examen - CI/CD

[![Mobile CI/CD Pipeline](https://github.com/KrCrimson/SM2_Examen_CICD/actions/workflows/ci-pipeline.yml/badge.svg)](https://github.com/KrCrimson/SM2_Examen_CICD/actions/workflows/ci-pipeline.yml)

## 1. Datos del Alumno
- **Nombre**: Sebastian Rodrigo Arce Bracamonte
- **Tecnología**: Flutter (Dart)

## 2. Enlace al Repositorio
[https://github.com/KrCrimson/SM2_Examen_CICD](https://github.com/KrCrimson/SM2_Examen_CICD)

## 3. Estado del Pipeline
El badge de estado se encuentra en la parte superior de este documento.

## 4. Evidencia de Tests
> *Instrucción:*
<img width="548" height="186" alt="image" src="https://github.com/user-attachments/assets/8f2bc2d9-f00c-4121-b85b-d1c87a2fb418" />
<img width="535" height="98" alt="image" src="https://github.com/user-attachments/assets/9deb1857-66da-46ad-981c-e8d1879eec37" />

## 5. Evidencia de Construcción
> *Instrucción:*
<img width="1552" height="736" alt="image" src="https://github.com/user-attachments/assets/ad8cbb94-6a1e-4fed-8a1f-f0e979bc4168" />


---

# 📱 Access Group - Sistema de Control de Acceso NFC

Sistema completo de control de acceso con tecnología NFC desarrollado en Flutter con arquitectura MVVM.

## 🏗️ Arquitectura del Proyecto

```
📁 Access_Group/
├── 📱 lib/                     # App Flutter (Frontend)
├── 🌐 backend/                 # API REST (Node.js + Express)
├── ⚙️ railway.toml            # Configuración Railway
├── 🚀 start-backend.sh        # Script de desarrollo
└── 📚 RAILWAY_DEPLOY.md       # Guía de despliegue
```

## 📋 Características

- ✅ **Autenticación segura** con JWT
- ✅ **Lectura NFC** con manejo de múltiples tags
- ✅ **Modo offline** con sincronización automática
- ✅ **Dashboard administrativo** completo
- ✅ **Gestión de asistencias** en tiempo real
- ✅ **Reportes y estadísticas** avanzadas
- ✅ **Arquitectura MVVM** escalable

## 🛠️ Tecnologías

### Frontend (Flutter)
- **Patrón**: MVVM con Provider
- **Base de datos local**: SQLite
- **NFC**: flutter_nfc_kit
- **HTTP**: http package
- **Estado**: Provider + ChangeNotifier

### Backend (Node.js)
- **Framework**: Express.js
- **Base de datos**: MongoDB Atlas
- **Autenticación**: bcrypt
- **Despliegue**: Railway
- **CORS**: Configurado para móviles

## 📡 API Endpoints

| Método | Endpoint | Descripción |
|--------|----------|-------------|
| `GET` | `/api/health` | Health check |
| `POST` | `/login` | Autenticación |
| `GET` | `/alumnos/:codigo` | Buscar alumno |
| `POST` | `/asistencias` | Registrar asistencia |
| `GET` | `/asistencias` | Listar asistencias |

## 🔧 Configuración

### Variables de Entorno (Backend)
```bash
MONGODB_URI=mongodb+srv://...
NODE_ENV=production
PORT=3000
HOST=0.0.0.0
```

### Configuración Flutter
```dart
// lib/config/api_config.dart
static const String _baseUrlProd = 'https://tu-app.up.railway.app';
static const bool _isProduction = true;
```

## 🚀 Inicio Rápido

1. **Clonar** el repositorio
2. **Backend**: `./start-backend.sh`
3. **Flutter**: `flutter run`
4. **Producción**: Ver [RAILWAY_DEPLOY.md](RAILWAY_DEPLOY.md)

---

**Desarrollado por**: Acees Group  
**Tecnología**: Flutter + Node.js + MongoDB  
**Despliegue**: Railway Platform
