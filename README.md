# JMRIFA - Sistema de Rifas de 999 Números

Una aplicación web completa para la gestión de rifas con 999 números, desarrollada para "JMrifas".

## 🎯 Características Principales

- **Sistema de Rifas**: 999 números (001-999) por sorteo
- **Múltiples Sorteos**: Gestión simultánea de varios sorteos
- **Panel Administrativo**: Control completo del sistema
- **Sistema de Pagos**: Validación y gestión de pagos
- **Notificaciones**: Sistema de notificaciones automáticas
- **Responsive Design**: Optimizado para móviles y desktop

## 🚀 Tecnologías Utilizadas

- **Frontend**: React 18 + TypeScript
- **Styling**: Tailwind CSS
- **Routing**: React Router DOM
- **Estado**: Context API
- **Iconos**: Lucide React
- **Notificaciones**: React Hot Toast

## 📁 Estructura del Proyecto

```
src/
├── components/          # Componentes reutilizables
│   ├── Header.tsx
│   ├── Footer.tsx
│   ├── SorteoCard.tsx
│   ├── NumberSelector.tsx
│   └── ProtectedRoute.tsx
├── pages/              # Páginas de la aplicación
│   ├── Home.tsx
│   ├── SorteoPage.tsx
│   ├── PaymentConfirmation.tsx
│   ├── ConfirmationSent.tsx
│   ├── SorteosActivos.tsx
│   ├── SorteosFinalizados.tsx
│   ├── TerminosCondiciones.tsx
│   └── admin/          # Páginas administrativas
│       ├── AdminLogin.tsx
│       ├── AdminDashboard.tsx
│       ├── GestionSorteos.tsx
│       ├── NuevoSorteo.tsx
│       └── GestionPagos.tsx
├── context/            # Contexto global
│   └── AppContext.tsx
├── types/              # Tipos TypeScript
│   └── index.ts
├── hooks/              # Hooks personalizados
│   └── useCountdown.ts
├── utils/              # Utilidades
│   └── index.ts
└── App.tsx
```

## 🎨 Diseño y UX

### Paleta de Colores
- **Primario**: Amarillo dorado (#FFD700)
- **Secundario**: Azul oscuro (#1a237e)
- **Éxito**: Verde (#4caf50)
- **Peligro**: Rojo (#f44336)

### Componentes Visuales
- Cards con sombras suaves
- Botones con efectos hover
- Animaciones sutiles
- Grid responsive para números
- Iconos claros y consistentes

## 📱 Páginas Principales

### 1. Página Principal (Home)
- Hero section con llamada a la acción
- Grid de sorteos activos
- Estadísticas generales
- Ganadores recientes

### 2. Página de Sorteo Individual
- Información detallada del sorteo
- Selector visual de números (001-999)
- Estados de números: Disponible, Reservado, Vendido
- Panel de compra con resumen

### 3. Confirmación de Pago
- Instrucciones de pago detalladas
- Upload de comprobante
- Formulario de datos de pago
- Métodos de pago: Pago Móvil, Transferencia, Zelle

### 4. Panel Administrativo
- Dashboard con estadísticas
- Gestión de sorteos
- Validación de pagos
- Gestión de participantes

## 🔧 Funcionalidades Técnicas

### Sistema de Reservas
- Bloqueo temporal de números (15 minutos)
- Liberación automática si no se completa el pago
- Sincronización en tiempo real

### Validación de Pagos
- Queue de pagos pendientes
- Notificación al admin de nuevos pagos
- Sistema de aprobación/rechazo

### Seguridad
- Validación de formularios
- Sanitización de inputs
- Protección de rutas admin
- Encriptación de datos sensibles

## 📊 Estructura de Datos

### Sorteo
```typescript
{
  id: string;
  nombre: string;
  descripcion: string;
  imagenes: string[];
  premio: string;
  precio: number;
  fecha: Date;
  ubicacion: string;
  estado: 'borrador' | 'activo' | 'finalizado';
  reglas: string[];
  createdAt: Date;
}
```

### Ticket
```typescript
{
  id: string;
  sorteoId: string;
  numero: string; // 001-999
  estado: 'disponible' | 'reservado' | 'vendido';
  fechaReserva?: Date;
  fechaVenta?: Date;
}
```

### Compra
```typescript
{
  id: string;
  sorteoId: string;
  usuario: Usuario;
  numeros: string[];
  total: number;
  metodoPago: 'pago_movil' | 'transferencia' | 'zelle';
  estado: 'pendiente' | 'aprobado' | 'rechazado';
  fechaCompra: Date;
}
```

## 🚀 Instalación y Configuración

### Prerrequisitos
- Node.js 16+ 
- npm o yarn

### Pasos de Instalación

1. **Clonar el repositorio**
   ```bash
   git clone <repository-url>
   cd jmrifa
   ```

2. **Instalar dependencias**
   ```bash
   npm install
   ```

3. **Configurar variables de entorno**
   ```bash
   cp .env.example .env
   # Editar .env con tus configuraciones
   ```

4. **Ejecutar en desarrollo**
   ```bash
   npm start
   ```

5. **Construir para producción**
   ```bash
   npm run build
   ```

## 🔐 Credenciales de Prueba

### Panel Administrativo
- **Usuario**: admin
- **Contraseña**: admin123

### Datos de Pago (Simulados)
- **Pago Móvil**: 04242623977 - 14649840 - Banco de Venezuela
- **Transferencia**: 0102-14649840 - 14649840 - Banco de Venezuela  
- **Zelle**: jmcreaciones722@gmail.com - Jose Manuel

## 📞 Contacto

- **WhatsApp**: +58 424 237 9561
- **Email**: jmcreaciones722@gmail.com
- **Empresa**: JMrifas

## ✅ Reglas de Negocio

- Compra mínima: 2 tickets
- Compra máxima: 10 tickets por transacción
- Asignación aleatoria de números
- Reserva de 15 minutos
- Validación en 24-48 horas
- Plazo de reclamo: 72 horas
- Solo mayores de 18 años
- Venezolanos o residentes legales
- Retiro personal obligatorio
- Aparición obligatoria en contenido audiovisual

## 🛠️ Scripts Disponibles

- `npm start` - Ejecuta la aplicación en modo desarrollo
- `npm run build` - Construye la aplicación para producción
- `npm test` - Ejecuta las pruebas
- `npm run eject` - Expone la configuración de webpack

## 📝 Licencia

Este proyecto es propiedad de "JMrifas" y está destinado para uso comercial.

---

**Desarrollado con ❤️ para JMrifas**