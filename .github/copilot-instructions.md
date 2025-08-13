# Copilot Instructions - Elize Educational App

## Codebase Overview
This is a Flutter educational management app built with **GetX architecture** for state management, dependency injection, and routing. The app serves dual user types: **representatives** (students/parents) and **personal** (teachers/staff) with sophisticated communication systems.

## Core Architecture Patterns

### 1. GetX State Management
- **Controllers**: Reactive state management with `GetxController`
- **Bindings**: Dependency injection pattern for modular dependencies
- **Routing**: Centralized routing via `app_pages.dart` with parameterized navigation
- **Memory Management**: Automatic disposal and lifecycle management

### 2. Dual User Type System
The app handles two distinct user flows:
- **Representatives**: Students/parents accessing student communications
- **Personal**: Teachers/staff managing educational communications

**Key Models:**
```dart
// Representatives use:
- Comunication (representative_comunication_response_model.dart)
- RepresentativeComunicationResponseModel

// Personal/Staff use:
- PersonalComunication (personal_comunication_response_model.dart)
- PersonalComunicationResponseModel
```

### 3. Provider Pattern
HTTP communication via `GetConnect`-based providers:
```dart
class ExampleProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.baseUrl = GlobalMemory.to.baseUrl;
    httpClient.addResponseModifier(/* logging & error handling */);
  }
}
```

**Key Providers:**
- `PersonalComunicationProvider`: Personal/staff communication endpoints
- `ComunicationProvider`: Representative communication endpoints
- All providers integrate `Logger()` for comprehensive debugging

### 4. GlobalMemory Singleton
Centralized app state management with `GetStorage` persistence:
```dart
GlobalMemory.to.user          // Current user data
GlobalMemory.to.institution   // Institution settings
GlobalMemory.to.dataNotification // OneSignal notification data
```

## Module Structure

### Core Modules
- **`active-chats/`**: Unified chat list for both user types with bidirectional filtering
- **`comunication-chat/`**: Representative chat interface
- **`personal-comunication-chat/`**: Personal/staff chat interface
- **`global/dashboard/`**: Main navigation hub with user type routing
- **`representative/`**: Student/parent specific modules
- **`personal/`**: Teacher/staff specific modules

### Navigation Patterns
```dart
// Standard navigation with complex arguments
Get.find<DashboardController>().goToComunicationFromNotification(
  c: notification.datos,
  tab: notification.tab,
  idAccessType: notification.idAccessType,
  idRepresentative: notification.idpersonaEstudiante,
  idpersona: notification.idpersona,
  idRol: notification.idRol,
  gotoChat: true,
);
```

## Critical Implementation Details

### 1. Chat Controller Initialization
PersonalComunicationChatController handles multiple argument types:
```dart
// Can receive:
- PersonalComunication object (direct navigation)
- Map arguments (from notifications/UI)
- Complex argument parsing with conditional endpoint selection
```

### 2. OneSignal Integration
Sophisticated notification handling via `one_signal.dart`:
- **Encryption**: AES decryption of notification payloads
- **Dual Handlers**: Separate logic for representative vs personal notifications
- **Real-time Chat**: Live message delivery to active chat controllers
- **Background Processing**: Notification click handling with app state restoration

### 3. Communication Flow Patterns
```dart
// Bidirectional vs Regular Communications
if (notification.comunicacionBidireccional) {
  // Handle chat messages (two-way)
  _handleBidirectionalCommunication(notification);
} else {
  // Handle announcements (one-way)
  _handleRegularCommunication(notification);
}
```

### 4. Active Chats Module
Centralized chat management with sophisticated filtering:
```dart
bool _esActiveChat(dynamic comunicacion) {
  // Complex filtering logic for both representative and personal communications
  // Handles read/unread states, bidirectional flags, and user type permissions
}
```

## Development Guidelines

### 1. Adding New Controllers
```dart
class NewController extends GetxController {
  // Always inject dependencies via constructor or Get.find()
  // Use reactive variables: RxString, RxList, RxBool
  // Implement proper onInit(), onReady(), onClose() lifecycle
}
```

### 2. Creating Providers
```dart
class NewProvider extends GetConnect {
  final logger = Logger();
  
  @override
  void onInit() {
    httpClient.baseUrl = GlobalMemory.to.baseUrl;
    // Add response modifiers for logging and error handling
  }
  
  Future<CustomResponse> methodName(params) async {
    // Always validate response.body != null
    // Return proper CustomResponse objects
    // Implement comprehensive error handling
  }
}
```

### 3. Binding Pattern
```dart
class NewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NewController>(() => NewController());
    Get.lazyPut<NewProvider>(() => NewProvider());
  }
}
```

### 4. Notification Handling
When modifying notification flows:
- Always update `one_signal.dart` for both user types
- Consider bidirectional vs regular communication types
- Update `GlobalMemory.to.dataNotification` for state persistence
- Test notification click handling from background/killed app states

## Common Patterns & Utilities

### 1. Error Handling
```dart
try {
  // Operation
} catch (e, s) {
  if (kDebugMode) {
    logger.e(e);
  }
  saveError(
    action: "action_name",
    error: e.toString(),
    stackTrace: s.toString(),
    proceso: "specific_process_name",
    token: dashboardController.modules.token,
  );
}
```

### 2. User Type Detection
```dart
// Check current user type
if (GlobalMemory.to.user.tipoPersona == "representative") {
  // Representative logic
} else {
  // Personal/staff logic
}
```

### 3. Chat Message Handling
```dart
// Real-time message enqueueing
controller.encolarResponse(respuesta);

// Auto-scroll management
Timer(Duration(milliseconds: 500), () {
  scrollController.animateTo(
    scrollController.position.maxScrollExtent,
    duration: Duration(milliseconds: 300),
    curve: Curves.easeOut,
  );
});
```

## Dependencies & Key Packages
- **GetX**: State management, DI, routing (`get: ^4.x.x`)
- **OneSignal**: Push notifications (`onesignal_flutter`)
- **GetStorage**: Local persistence (`get_storage`)
- **Logger**: Comprehensive logging (`logger`)
- **Encrypt**: AES encryption for notifications (`encrypt`)
- **HTTP**: Custom GetConnect-based providers

## Testing Considerations
- Mock providers using GetX dependency injection
- Test dual user type flows separately
- Validate notification encryption/decryption
- Test complex navigation argument passing
- Verify chat real-time message delivery

## Performance Notes
- Lazy loading of controllers via `Get.lazyPut()`
- Proper disposal in `onClose()` methods
- Memory-efficient image handling in chat
- Background notification processing optimization
- Reactive UI updates minimize rebuilds

When working on this codebase, always consider the dual user type architecture and ensure changes work for both representatives and personal users. Test notification flows thoroughly and validate chat functionality across different communication types.


## Preferencias adicionales del usuario (PARA IA)

Estrategia General
Reusar y corregir antes de crear

Si ya existe código que cumple (o casi cumple) la función, arréglalo o adáptalo en lugar de reinventar.

Solo implementa desde cero cuando no haya nada reutilizable.

Panorama completo antes de actuar

Analiza siempre el flujo y las dependencias: contexto de datos, posibles errores y necesidades de logging.

Documenta tu plan brevemente con comentarios al inicio de cada módulo o función.

Convenciones de Documentación
Comentarios útiles: cada función debe incluir

```dart
/// Qué hace  
/// 
///  [nombre] descripción
/// Resultado: descripción
```

Cambios y procesos: al corregir código existente, escribe

```dart
// FIX: corregido X para manejar casos de Y
```

Manejo de Errores y Logging
Errores críticos: envuélvelos en try-catch y registra con

```dart
try {
  // ...
} catch (e, st) {
  _logger.e('''  
  ERROR en función X:
  Mensaje: $e  
  Stack: $st  
  ''');
  rethrow;
}
```

Información de depuración: usa siempre un solo string multilínea:

```dart
_logger.i('''
DATOS DE ARRAY:
 • elemento[1]: ${array[1]}
 • elemento[2]: ${array[2]}
''');
```

Advertencias o rutas alternativas:

```dart
_logger.w('''  
Ruta inesperada en función X:
 • variable A: $a  
 • variable B: $b  
''');
```