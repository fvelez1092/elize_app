# Módulo Active Chats

## Descripción General

El módulo **Active Chats** proporciona una vista centralizada de todas las comunicaciones activas que permiten conversación bidireccional entre personal educativo y representantes. Este módulo reemplaza la funcionalidad de chat P2P independiente, centralizando las conversaciones en las comunicaciones institucionales existentes.

## Arquitectura

### Estructura de Archivos

```
lib/app/modules/active-chats/
├── bindings/
│   └── active_chats_binding.dart      # Inyección de dependencias
├── controllers/
│   └── active_chats_controller.dart   # Lógica de negocio
├── views/
│   └── active_chats_view.dart         # Vista principal
├── widgets/
│   └── active_chat_item_widget.dart   # Widget de item individual
└── README.md                          # Este archivo
```

### Dependencias

- **GetX**: Gestión de estado y navegación
- **ComunicationsController**: Controller existente para obtener comunicaciones
- **Routes**: Sistema de navegación de la app
- **Modelos existentes**: `Comunication`, `Respuesta`

## Funcionamiento

### Flujo de Datos

1. **Inicialización**: El `ActiveChatsController` se inicializa y obtiene referencia al `ComunicationsController`
2. **Carga de Datos**: Se utiliza el endpoint existente de comunicaciones para obtener todos los datos
3. **Filtrado**: Se aplican criterios para determinar qué comunicaciones califican como "chats activos"
4. **Presentación**: Los chats activos se muestran en una lista con estadísticas y acceso directo

### Criterios de Filtrado

Una comunicación califica como "chat activo" si cumple **TODOS** estos criterios:

```dart
bool _esActiveChat(Comunication comunicacion) {
  // 1. Debe poder responder (campo del endpoint existente)
  if (!comunicacion.puedeResponder) return false;

  // 2. No debe estar vencida (calculado con fechaCaducidad del endpoint)
  if (comunicacion.estaVencida) return false;

  // 3. Debe tener fecha de caducidad (para mostrar tiempo restante)
  if (comunicacion.fechaCaducidad == null) return false;

  return true;
}
```

### Datos Utilizados (Solo Endpoints Existentes)

| Campo             | Origen             | Uso                              |
|-------------------|--------------------|----------------------------------|
| `puedeResponder`  | API Comunicaciones | Determinar si se puede chatear   |
| `estaVencida`     | API Comunicaciones | Filtrar comunicaciones expiradas |
| `fechaCaducidad`  | API Comunicaciones | Calcular tiempo restante         |
| `asunto`          | API Comunicaciones | Título del chat                  |
| `emisor`          | API Comunicaciones | Nombre del participante          |
| `detalle`         | API Comunicaciones | Contenido inicial                |
| `respuestas[]`    | API Comunicaciones | Historial de mensajes            |
| `visto`           | API Comunicaciones | Estado de lectura                |
| `tipo`            | API Comunicaciones | Categorización visual            |

## Componentes

### ActiveChatsController

**Responsabilidades:**
- Obtener y filtrar comunicaciones activas
- Gestionar estados de carga y refresco
- Proporcionar estadísticas de los chats
- Manejar navegación a chats individuales

**Métodos Principales:**

```dart
// Carga inicial de chats activos
Future<void> loadActiveChats()

// Refresco de datos desde el backend
Future<void> refreshActiveChats()

// Navegación a chat específico
void openChat(Comunication comunicacion)

// Obtiene estadísticas de los chats
Map<String, int> get estadisticas

// Obtiene el último mensaje de una comunicación
String getUltimoMensaje(Comunication comunicacion)

// Obtiene tiempo restante hasta expiración
String getTiempoRestante(Comunication comunicacion)
```

### ActiveChatsView

**Características:**
- **Header con estadísticas**: Total de chats, con mensajes, sin leer
- **Lista de chats activos**: Scroll vertical con pull-to-refresh
- **Estados vacíos**: Mensaje cuando no hay chats activos
- **Integración con tema**: Colores y estilos consistentes

### ActiveChatItemWidget

**Elementos visuales:**
- **Información principal**: Asunto y tipo de comunicación
- **Emisor**: Nombre de quien envió la comunicación
- **Último mensaje**: Truncado a 50 caracteres (o contenido original si no hay respuestas)
- **Indicadores**: Tiempo restante, estado de lectura
- **Interacción**: Tap para abrir el chat completo

## Integración

### Navegación

**Ruta:** `/active-chats`

**Acceso:**
1. **Dashboard** → **Comunicaciones** → **Speed Dial** → **"Chats Activos"**
2. **Programático**: `Get.toNamed(Routes.activeChats)`

### Binding

```dart
class ActiveChatsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ActiveChatsController>(() => ActiveChatsController());
  }
}
```

## Estados de la Vista

### Cargando
- Muestra indicador de progreso circular
- Bloquea interacciones hasta completar carga

### Sin Chats Activos
- Mensaje explicativo: "No tienes comunicaciones activas en este momento"
- Sugerencia de revisar comunicaciones vencidas o crear nuevas

### Con Chats Activos
- Lista scrolleable de comunicaciones
- Pull-to-refresh habilitado
- Estadísticas en el header

### Error
- Manejo de errores de red o API
- Opciones de reintentar

## Estadísticas

El módulo proporciona las siguientes métricas en tiempo real:

```dart
Map<String, int> get estadisticas {
  return {
    'total': activeChats.length,
    'conMensajes': activeChats.where((chat) => chat.tieneRespuestas).length,
    'sinLeer': activeChats.where((chat) => chat.visto != true).length,
    'enviados': activeChats.where((chat) => chat.isEnviado).length,
    'recibidos': activeChats.where((chat) => chat.isRecibido).length,
  };
}
```

## Diferencias con Chat P2P

| Aspecto | Chat P2P (Anterior) | Active Chats (Actual) |
|---------|-------------------|----------------------|
| **Origen de datos** | API independiente | Comunicaciones existentes |
| **Gestión** | Conversaciones libres | Ligadas a comunicaciones institucionales |
| **Expiración** | Sin límite temporal | Basada en `fechaCaducidad` |
| **Permisos** | Cualquier usuario | Basado en `puedeResponder` |
| **Contenido** | Mensajes libres | Respuestas a comunicaciones |
| **Seguimiento** | Independiente | Integrado con sistema institucional |

## Migración Realizada

### Cambios en ChatSpeedDialWidget

**Antes:**
```dart
onTap: () => _navigateToChatList(), // Iba a chat P2P
label: 'Abrir Chats',
```

**Después:**
```dart
onTap: () => _navigateToActiveChats(), // Va a chats activos
label: 'Chats Activos',
```

### ChatListController

- **Funcionalidad P2P**: Deshabilitada temporalmente con mocks
- **Navegación**: Redirigida a active-chats
- **Estado**: Mantenido para compatibilidad futura

## Beneficios

1. **Centralización**: Todas las conversaciones en un solo lugar
2. **Control institucional**: Las conversaciones están ligadas a comunicaciones oficiales
3. **Gestión temporal**: Las conversaciones tienen límites de tiempo definidos
4. **Trazabilidad**: Mejor seguimiento y control de las comunicaciones
5. **Eficiencia**: Reutiliza endpoints y datos existentes
6. **Consistencia**: Integración natural con el flujo de trabajo actual

## Consideraciones Futuras

### Posibles Mejoras

1. **Notificaciones Push**: Para nuevas respuestas en chats activos
2. **Búsqueda/Filtrado**: Por emisor, asunto o fecha
3. **Paginación**: Para manejar gran volumen de comunicaciones
4. **Cache Local**: Mejorar rendimiento con almacenamiento local
5. **Respuestas Rápidas**: Templates de respuestas comunes

### Escalabilidad

- **Rendimiento**: El filtrado es eficiente para cientos de comunicaciones
- **Memoria**: Lista reactiva optimizada con GetX
- **Red**: Reutiliza datos ya cargados en comunicaciones

## Testing

### Casos de Prueba Recomendados

1. **Filtrado correcto**: Solo comunicaciones que permiten respuesta y no están vencidas
2. **Estadísticas precisas**: Conteos correctos de cada métrica
3. **Navegación**: Apertura correcta de chats individuales
4. **Refresco**: Actualización de datos desde el backend
5. **Estados vacíos**: Manejo correcto cuando no hay chats activos
6. **Rendimiento**: Tiempo de carga y uso de memoria

### Mock Data

Para testing, se pueden usar comunicaciones con:
- `puedeResponder: true/false`
- `estaVencida: true/false`
- `fechaCaducidad: DateTime.now().add/subtract(...)`
- `respuestas: []` (vacío o con datos)

## Mantenimiento

### Monitoreo

- **Rendimiento**: Tiempo de carga de la vista
- **Uso**: Frecuencia de acceso a chats activos
- **Errores**: Fallos en filtrado o navegación

### Actualizaciones

El módulo se mantiene automáticamente actualizado gracias a:
- **Reactive streams**: `ever()` escucha cambios en comunicaciones
- **Lazy loading**: Solo se cargan datos cuando es necesario
- **Estado centralizado**: GetX gestiona actualizaciones automáticas

---

## Contacto

Para preguntas sobre este módulo o mejoras, contactar al equipo de desarrollo.

**Última actualización**: Julio 2025
**Versión**: 1.0.0
**Estado**: Producción
