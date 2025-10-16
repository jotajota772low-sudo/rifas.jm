# Documentación Técnica - JMRIFA

## Arquitectura del Sistema

### Frontend (React + TypeScript)
- **Framework**: React 18 con TypeScript
- **Routing**: React Router DOM v6
- **Estado Global**: Context API
- **Styling**: Tailwind CSS
- **Iconos**: Lucide React
- **Notificaciones**: React Hot Toast

### Estructura de Componentes

#### Componentes Base
- `Header`: Navegación principal con menú responsive
- `Footer`: Información de contacto y enlaces
- `SorteoCard`: Tarjeta de sorteo con información y CTA
- `NumberSelector`: Selector visual de números 001-999
- `ProtectedRoute`: Protección de rutas administrativas

#### Páginas Públicas
- `Home`: Página principal con hero section y grid de sorteos
- `SorteoPage`: Página individual de sorteo con selector
- `PaymentConfirmation`: Formulario de confirmación de pago
- `ConfirmationSent`: Confirmación de envío exitoso
- `SorteosActivos`: Lista de sorteos disponibles
- `SorteosFinalizados`: Historial de ganadores
- `TerminosCondiciones`: Términos y condiciones legales

#### Páginas Administrativas
- `AdminLogin`: Autenticación de administradores
- `AdminDashboard`: Panel principal con estadísticas
- `GestionSorteos`: CRUD de sorteos
- `NuevoSorteo`: Formulario de creación de sorteos
- `GestionPagos`: Validación y gestión de pagos

## Flujo de Datos

### Estado Global (Context API)
```typescript
interface AppState {
  sorteos: Sorteo[];
  tickets: Ticket[];
  compras: Compra[];
  ganadores: Ganador[];
  configuracion: Configuracion;
  loading: boolean;
  error: string | null;
}
```

### Acciones Disponibles
- `SET_SORTEOS`: Cargar lista de sorteos
- `ADD_SORTEO`: Agregar nuevo sorteo
- `UPDATE_SORTEO`: Actualizar sorteo existente
- `SET_TICKETS`: Cargar tickets
- `UPDATE_TICKET`: Actualizar estado de ticket
- `SET_COMPRAS`: Cargar compras
- `ADD_COMPRA`: Agregar nueva compra
- `UPDATE_COMPRA`: Actualizar estado de compra

## Sistema de Números

### Generación de Números
- Rango: 001-999 (999 números por sorteo)
- Formato: String con padding de ceros
- Estados: `disponible`, `reservado`, `vendido`

### Selector Visual
- Grid responsive (3 columnas móvil, 10+ desktop)
- Estados visuales con colores:
  - Verde: Disponible
  - Amarillo: Reservado (15 min)
  - Rojo: Vendido
  - Azul: Seleccionado por usuario

### Reserva Temporal
- Bloqueo de 15 minutos al seleccionar
- Liberación automática si no se completa pago
- Sincronización en tiempo real

## Sistema de Pagos

### Métodos Soportados
1. **Pago Móvil**
   - Teléfono: 04242623977
   - Cédula: 14649840
   - Banco: Banco de Venezuela

2. **Transferencia Bancaria**
   - Banco: Banco de Venezuela
   - Cuenta: 0102-14649840
   - Cédula: 14649840

3. **Zelle**
   - Email: jmcreaciones722@gmail.com
   - Nombre: Jose Manuel

### Flujo de Validación
1. Usuario realiza pago
2. Sube comprobante
3. Admin valida en 24-48 horas
4. Aprobación/rechazo
5. Notificación automática
6. Asignación de números

## Panel Administrativo

### Autenticación
- Usuario: `admin`
- Contraseña: `admin123`
- Token almacenado en localStorage
- Protección de rutas con `ProtectedRoute`

### Dashboard
- Estadísticas en tiempo real
- Gráficas de ventas
- Actividad reciente
- Acciones rápidas

### Gestión de Sorteos
- CRUD completo de sorteos
- Estados: borrador, activo, finalizado
- Upload de imágenes múltiples
- Configuración de reglas personalizadas

### Gestión de Pagos
- Lista de pagos pendientes
- Validación de comprobantes
- Aprobación/rechazo con comentarios
- Asignación automática de números

## Responsive Design

### Breakpoints
- Mobile: < 768px
- Tablet: 768px - 1024px
- Desktop: > 1024px

### Adaptaciones Móviles
- Menú hamburguesa
- Grid de números: 3 columnas
- Cards apiladas
- Formularios optimizados para touch
- Botones de tamaño adecuado

## Optimizaciones

### Performance
- Lazy loading de imágenes
- Paginación en listas grandes
- Memoización de componentes pesados
- Debounce en búsquedas

### SEO
- Meta tags dinámicos
- URLs semánticas
- Alt text en imágenes
- Estructura semántica HTML

### Accesibilidad
- Navegación por teclado
- Contraste adecuado
- Textos alternativos
- ARIA labels

## Seguridad

### Validación Frontend
- Sanitización de inputs
- Validación de tipos
- Límites de archivos
- Rate limiting en formularios

### Protección de Rutas
- Autenticación requerida
- Tokens de sesión
- Redirección automática
- Logout seguro

## Testing

### Estrategia de Pruebas
- Unit tests para utilidades
- Integration tests para componentes
- E2E tests para flujos críticos
- Visual regression tests

### Herramientas
- Jest para unit tests
- React Testing Library
- Cypress para E2E
- Storybook para componentes

## Deployment

### Build de Producción
```bash
npm run build
```

### Optimizaciones de Build
- Minificación de código
- Compresión de imágenes
- Tree shaking
- Code splitting

### Hosting Recomendado
- **Frontend**: Vercel, Netlify
- **Backend**: Railway, Render
- **Base de datos**: PostgreSQL, MongoDB
- **Storage**: Cloudinary, AWS S3

## Monitoreo

### Métricas Clave
- Tiempo de carga de páginas
- Tasa de conversión
- Errores de JavaScript
- Performance de API

### Herramientas
- Google Analytics
- Sentry para errores
- Lighthouse para performance
- Web Vitals

## Mantenimiento

### Actualizaciones
- Dependencias mensuales
- Security patches inmediatos
- Feature updates trimestrales
- Bug fixes semanales

### Backup
- Código en Git
- Base de datos diaria
- Archivos de usuario
- Configuraciones

## Escalabilidad

### Arquitectura Futura
- Microservicios
- CDN para assets
- Caché distribuido
- Load balancing

### Consideraciones
- Base de datos distribuida
- API Gateway
- Message queues
- Container orchestration
