# Configuración de Entorno

## Requisitos

- Node.js 18+ 
- npm 9+
- Angular CLI 19.2.20+
- Backend disponible en http://localhost:8080

## Variables de Configuración

### URL de API

La aplicación se conecta al backend en:
```
http://localhost:8080/api
```

Endpoints esperados:
- `http://localhost:8080/api/cards` - Gestión de tarjetas
- `http://localhost:8080/api/transactions` - Gestión de transacciones

### Puerto de Desarrollo

Por defecto: `http://localhost:4200`

Para cambiar el puerto:
```bash
ng serve --port 4300
```

## Instalación

### 1. Clonar el repositorio

```bash
git clone <repository-url>
cd card-platform-ui
```

### 2. Instalar dependencias

```bash
npm install
```

### 3. Iniciar el servidor de desarrollo

```bash
npm start
```

O si necesitas compilar primero:
```bash
npm run build
npm run serve:ssr:card-platform-ui
```

## Configuración del Backend

El backend debe estar disponible y activo antes de usar la aplicación.

### Endpoints Requeridos

#### Tarjetas

**Crear Tarjeta**
```
POST /api/cards
Content-Type: application/json

{
  "pan": "4111111111111111",
  "titular": "Juan Pérez",
  "cedula": "1712345678",
  "tipo": "Debito",
  "telefono": "0987654321"
}

Response (200):
{
  "codigo": "00",
  "mensaje": "Tarjeta creada exitosamente",
  "identificador": "CARD-12345",
  "panEnmascarado": "4111****1111",
  "numeroValidacion": 42
}
```

**Obtener Detalles de Tarjeta**
```
GET /api/cards/{identificador}

Response (200):
{
  "titular": "Juan Pérez",
  "cedula": "1712345678",
  "telefono": "0987654321",
  "panEnmascarado": "4111****1111",
  "estado": "CREADA"
}
```

**Eliminar Tarjeta**
```
DELETE /api/cards/{identificador}

Response (200):
{
  "codigo": "00",
  "mensaje": "Tarjeta eliminada exitosamente"
}
```

**Enrolar Tarjeta**
```
POST /api/cards/enrol
Content-Type: application/json

{
  "identificador": "CARD-12345",
  "numeroValidacion": 42
}

Response (200):
{
  "codigo": "00",
  "mensaje": "Tarjeta enrolada exitosamente",
  "panEnmascarado": "4111****1111"
}
```

#### Transacciones

**Crear Transacción**
```
POST /api/transactions
Content-Type: application/json

{
  "identificador": "CARD-12345",
  "referencia": "123456",
  "total": 99.99,
  "direccion": "Av. Principal 123"
}

Response (200):
{
  "codigo": "00",
  "mensaje": "Transacción creada exitosamente",
  "estadoTransaccion": "Aprobada",
  "referencia": "123456"
}
```

**Anular Transacción**
```
POST /api/transactions/annul
Content-Type: application/json

{
  "identificador": "CARD-12345",
  "referencia": "123456",
  "total": 99.99
}

Response (200):
{
  "codigo": "00",
  "mensaje": "Transacción anulada exitosamente",
  "referencia": "123456"
}
```

## Códigos de Respuesta

| Código | Significado |
|--------|------------|
| 00 | Éxito |
| 01 | Error general |
| 02 | Validación fallida |

## Variables de Entorno (Futuro)

Para agregar variables de entorno, crea un archivo `environment.ts`:

```typescript
// src/environments/environment.ts
export const environment = {
  production: false,
  apiUrl: 'http://localhost:8080/api'
};

// src/environments/environment.prod.ts
export const environment = {
  production: true,
  apiUrl: 'https://api.ejemplo.com'
};
```

## Scripts Disponibles

```bash
# Desarrollo
npm start                      # Inicia servidor dev (ng serve)
npm run build                  # Compila para producción
npm run watch                  # Compila en modo watch
npm test                       # Ejecuta pruebas unitarias

# SSR (Server-Side Rendering)
npm run serve:ssr:card-platform-ui  # Ejecuta versión SSR

# Limpieza
npm run clean                  # Borra directorio dist
```

## Troubleshooting

### Puerto 4200 está en uso

```bash
# Cambiar a otro puerto
ng serve --port 4300

# O matar el proceso
lsof -ti:4200 | xargs kill -9
```

### Error de conexión al backend

Verifica que:
1. El backend está corriendo en `http://localhost:8080`
2. No hay problemas de CORS
3. El backend está respondiendo en `/api/cards` y `/api/transactions`

### Módulos no encontrados

```bash
# Reinstalar dependencias
rm -rf node_modules package-lock.json
npm install
```

### Problema con compilación TypeScript

```bash
# Limpiar cache de TypeScript
npm run build -- --configuration development --poll=2000
```

## Performance

Para mejor rendimiento en producción:

```bash
# Build optimizado
ng build --configuration production

# Análisis del bundle
ng build --configuration production --stats-json
webpack-bundle-analyzer dist/card-platform-ui/stats.json
```

## Seguridad

- ✔️ Valida todos los inputs en cliente
- ✔️ No almacenes datos sensibles en LocalStorage
- ✔️ Implementa HTTPS en producción
- ✔️ Configura CORS apropiadamente en el backend
- ✔️ Usa tokens JWT para autenticación (futuro)

## Deployment

### Vercel
```bash
npm install -g vercel
vercel
```

### Netlify
```bash
npm install -g netlify-cli
netlify deploy --prod --dir=dist
```

### Docker
```dockerfile
FROM node:18 AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

FROM node:18-slim
WORKDIR /app
COPY --from=build /app/dist ./dist
EXPOSE 4200
CMD ["npm", "run", "serve:ssr:card-platform-ui"]
```

## Actualizar Dependencias

```bash
# Ver actualizaciones disponibles
npm outdated

# Actualizar todos
npm update

# Actualizar específica
npm install @angular/core@latest
```

## Contacto y Soporte

Para problemas o preguntas sobre la configuración, contacta al equipo de desarrollo.

