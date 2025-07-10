# Documentación Técnica - Active Chats Module

## Análisis de Implementación

### Extensiones de Modelo

El módulo extiende los modelos existentes con getters calculados para facilitar el trabajo:

```dart
extension ComunicationActiveChat on Comunication {
  /// Determina si la comunicación tiene respuestas
  bool get tieneRespuestas => respuestas?.isNotEmpty ?? false;
  
  /// Determina si es una comunicación enviada por el usuario actual
  bool get isEnviado => /* lógica basada en emisor */;
  
  /// Determina si es una comunicación recibida por el usuario actual
  bool get isRecibido => !isEnviado;
  
  /// Calcula si está vencida basándose en fechaCaducidad
  bool get estaVencida => fechaCaducidad?.isBefore(DateTime.now()) ?? true;
}
```

### Patrón de Diseño

El módulo sigue el patrón **MVC con GetX**:

1. **Model**: Reutiliza `Comunication` y `Respuesta` existentes
2. **View**: `ActiveChatsView` presenta los datos
3. **Controller**: `ActiveChatsController` gestiona lógica de negocio
4. **Binding**: `ActiveChatsBinding` maneja inyección de dependencias

### Gestión de Estado

```dart
class ActiveChatsController extends GetxController {
  // Estados reactivos
  final RxList<Comunication> activeChats = <Comunication>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isRefreshing = false.obs;
  
  // Dependencias
  late ComunicationsController comunicationsController;
  
  @override
  void onInit() {
    super.onInit();
    
    // Configurar listener reactivo
    ever(comunicationsController.allComunications, (_) {
      _updateActiveChats();
    });
  }
}
```

## Flujo de Datos Detallado

### 1. Inicialización

```mermaid
graph TD
    A[ActiveChatsController.onInit] --> B[Obtener ComunicationsController]
    B --> C[Configurar listener reactivo]
    C --> D[loadActiveChats()]
    D --> E[Verificar datos cargados]
    E --> F{¿Datos existentes?}
    F -->|No| G[Fetch desde API]
    F -->|Sí| H[_updateActiveChats()]
    G --> H
    H --> I[Filtrar comunicaciones activas]
    I --> J[Ordenar por fecha]
    J --> K[Actualizar activeChats.obs]
```

### 2. Filtrado de Comunicaciones

```dart
bool _esActiveChat(Comunication comunicacion) {
  // Criterio 1: Capacidad de respuesta
  if (!comunicacion.puedeResponder) return false;
  
  // Criterio 2: Estado de vencimiento
  if (comunicacion.estaVencida) return false;
  
  // Criterio 3: Fecha de caducidad válida
  if (comunicacion.fechaCaducidad == null) return false;
  
  return true;
}
```

### 3. Actualización Reactiva

El sistema responde automáticamente a cambios en las comunicaciones:

```dart
// En onInit()
ever(comunicationsController.allComunications, (_) {
  _updateActiveChats(); // Se ejecuta automáticamente
});
```

## Componentes UI

### ActiveChatsView

**Layout Structure:**
```
AppBar
├── Title: "Chats Activos"
└── Actions: [RefreshButton]

Body
├── StatisticsHeader
│   ├── TotalChats
│   ├── ChatsWithMessages  
│   └── UnreadChats
├── Divider
└── ChatsList
    ├── RefreshIndicator
    └── ListView.builder
        └── ActiveChatItemWidget (repeated)
```

**Estado Loading:**
```dart
Obx(() => controller.isLoading.value
  ? Center(child: CircularProgressIndicator())
  : _buildContent()
)
```

### ActiveChatItemWidget

**Estructura del Widget:**
```dart
Card(
  child: ListTile(
    title: Text(comunicacion.asunto ?? 'Sin asunto'),
    subtitle: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(comunicacion.tipo ?? 'General'),
        Text(comunicacion.emisor ?? 'Sin emisor'),
        Text(controller.getUltimoMensaje(comunicacion)),
      ],
    ),
    trailing: _buildTimeRemaining(),
    onTap: () => controller.openChat(comunicacion),
  ),
)
```

## Gestión de Performance

### Optimizaciones Implementadas

1. **Lazy Loading**: Los datos solo se cargan cuando el controller se usa
2. **Reactive Filtering**: Solo se filtran cuando cambian los datos fuente
3. **Efficient Sorting**: Ordenamiento una sola vez después del filtrado
4. **Widget Reuse**: ListView.builder reutiliza widgets automáticamente

### Memoria

```dart
@override
void onClose() {
  // GetX automáticamente limpia observables
  // No hay memoria manual requerida
  super.onClose();
}
```

### Red

- **Zero Additional API Calls**: Reutiliza datos de ComunicationsController
- **Smart Refresh**: Solo refresca cuando el usuario lo solicita explícitamente
- **Error Handling**: Maneja fallos de red gracefulmente

## Casos de Uso

### 1. Representante con Múltiples Estudiantes

```dart
// Las comunicaciones se filtran automáticamente por contexto
// No hay lógica adicional requerida - el endpoint ya filtra por usuario
```

### 2. Personal Educativo

```dart
// Mismo comportamiento - el filtrado se basa en permisos del endpoint
// puedeResponder viene del backend según el rol del usuario
```

### 3. Comunicaciones Expiradas

```dart
// Se excluyen automáticamente del filtro
if (comunicacion.estaVencida) return false;
```

## Testing Strategy

### Unit Tests

```dart
group('ActiveChatsController', () {
  test('debe filtrar comunicaciones correctamente', () {
    // Given: Lista de comunicaciones mixtas
    // When: Se aplica filtrado
    // Then: Solo aparecen las que permiten respuesta y no están vencidas
  });
  
  test('debe calcular estadísticas correctamente', () {
    // Given: Lista conocida de chats
    // When: Se consultan estadísticas
    // Then: Los números coinciden con la data
  });
});
```

### Widget Tests

```dart
testWidgets('ActiveChatsView muestra lista correctamente', (tester) async {
  // Given: Controller con datos mock
  // When: Se construye la vista
  // Then: Se muestran todos los elementos esperados
});
```

### Integration Tests

```dart
testWidgets('Navegación completa de chats activos', (tester) async {
  // Given: App inicializada
  // When: Usuario navega Dashboard -> Comunicaciones -> Chats Activos
  // Then: Se muestra la vista con datos reales
});
```

## Error Handling

### Escenarios de Error

1. **ComunicationsController no registrado**
   ```dart
   if (!Get.isRegistered<ComunicationsController>()) {
     // Log error y mostrar mensaje al usuario
     return;
   }
   ```

2. **Error de red en refresh**
   ```dart
   try {
     await comunicationsController.fetchComunications(isFirst: true);
   } catch (e) {
     // Mostrar snackbar con error
     // Mantener datos locales si existen
   }
   ```

3. **Datos corruptos**
   ```dart
   // El filtrado _esActiveChat maneja null safety
   if (comunicacion.fechaCaducidad == null) return false;
   ```

## Configuración de Desarrollo

### Debugging

```dart
void _updateActiveChats() {
  if (kDebugMode) {
    print('Actualizando chats activos...');
    print('Total comunicaciones: ${comunicationsController.allComunications.length}');
    print('Chats activos encontrados: ${activeChats.length}');
  }
}
```

### Mock Data para Testing

```dart
final mockCommunications = [
  Comunication(
    id: 1,
    asunto: 'Test Chat Activo',
    emisor: 'Prof. Test',
    puedeResponder: true,
    estaVencida: false,
    fechaCaducidad: DateTime.now().add(Duration(days: 5)),
  ),
  // ... más mocks
];
```

## Roadmap

### Versión 1.1 (Próxima)
- [ ] Filtros avanzados (por tipo, emisor, fecha)
- [ ] Búsqueda en chats activos
- [ ] Notificaciones push para nuevas respuestas

### Versión 1.2 (Futuro)
- [ ] Cache local con SQLite
- [ ] Respuestas rápidas (templates)
- [ ] Indicadores de tipeo en tiempo real

### Versión 2.0 (Visión)
- [ ] Chat grupal para comunicaciones a múltiples destinatarios
- [ ] Archivos adjuntos en respuestas
- [ ] Integración con calendario para recordatorios

---

**Documentación técnica actualizada**: Julio 2025
**Responsable**: Equipo de Desarrollo Mobile
