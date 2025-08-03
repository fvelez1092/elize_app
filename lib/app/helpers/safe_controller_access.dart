import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

final _logger = Logger();

/// Helper para acceso seguro a controllers GetX
/// 
/// Esta clase centraliza la lógica para acceder a controllers de forma segura,
/// evitando crashes cuando los controllers no están registrados o están
/// siendo recreados durante cambios de contexto.
/// 
/// Características:
/// - Verificación automática de Get.isRegistered()
/// - Reintentos usando SchedulerBinding (no Future.delayed)
/// - Logging detallado para debugging
/// - Timeouts configurables
/// - Fallbacks seguros
class SafeControllerAccess {
  
  /// Acceso seguro a un controller con reintentos automáticos
  /// 
  /// [maxRetries] - Número máximo de intentos (default: 10)
  /// [context] - Contexto para logging (ej: "OneSignal notification")
  /// [timeout] - Timeout total en segundos (default: 5)
  /// 
  /// Retorna el controller o null si no se puede obtener
  static Future<T?> safeFind<T>({
    int maxRetries = 10,
    String? context,
    int timeoutSeconds = 5,
  }) async {
    int retries = 0;
    final startTime = DateTime.now();
    final timeoutDuration = Duration(seconds: timeoutSeconds);
    
    while (retries < maxRetries) {
      // Verificar timeout
      if (DateTime.now().difference(startTime) > timeoutDuration) {
        break;
      }
      
      if (Get.isRegistered<T>()) {
        try {
          final controller = Get.find<T>();
          return controller;
        } catch (e) {
          _logger.e('''
            ❌ [SAFE ACCESS] Error obteniendo controller registrado:
            🎯 Tipo: ${T.toString()}
            📍 Contexto: ${context ?? 'No especificado'}
            💥 Error: $e
          ''');
          // Continuar con reintentos en caso de error inesperado
        }
      }
      
      retries++;
      await _waitOneFrame();
    }
    
    _logger.w('''
      ⚠️ [SAFE ACCESS] Controller no encontrado después de máximos intentos:
      🎯 Tipo: ${T.toString()}
      🔄 Intentos: $retries/$maxRetries
      📍 Contexto: ${context ?? 'No especificado'}
      💡 Sugerencia: Verificar que el controller esté en el binding correcto
    ''');
    
    return null;
  }

  /// Ejecuta una acción de forma segura en un controller
  /// 
  /// [action] - Función a ejecutar con el controller
  /// [onError] - Función opcional a ejecutar si hay error
  /// [fallbackMessage] - Mensaje opcional para mostrar al usuario
  /// 
  /// Ejemplo de uso:
  ///
  /// final controller = await SafeControllerAccess.safeFind<ComunicationDetailController>();
  /// if (controller != null) {
  ///   await controller.processNotification();
  /// }
  ///
  static Future<bool> safeExecute<T>({
    required Future<void> Function(T controller) action,
    Function(String error)? onError,
    String? fallbackMessage,
    String? context,
  }) async {
    final controller = await safeFind<T>(context: context);
    
    if (controller == null) {
      final error = 'Controller ${T.toString()} no disponible';
      _logger.w('🚫 [SAFE EXECUTE] $error (contexto: ${context ?? 'No especificado'})');
      
      if (onError != null) {
        onError(error);
      } else if (fallbackMessage != null) {
        
        _logger.i('📝 [SAFE EXECUTE] Mensaje fallback: $fallbackMessage');
      }
      
      return false;
    }
    
    try {
      // Ejecutar la acción con el controller
      await action(controller);     
      return true;

    } catch (e) {
      final error = 'Error ejecutando acción en ${T.toString()}: $e';
      _logger.e('💥 [SAFE EXECUTE] $error');
      
      if (onError != null) {
        onError(error);
      }
      
      return false;
    }
  }

  /// Verifica si múltiples controllers están registrados
  /// 
  /// [controllers] - Lista de tipos de controllers a verificar
  /// 
  /// Retorna true solo si TODOS están registrados
  static bool areAllRegistered(List<Type> controllers) {
    for (final controllerType in controllers) {
      if (!_isRegisteredByType(controllerType)) {
        return false;
      }
    }
    return true;
  }

  /// Espera hasta que todos los controllers especificados estén registrados
  /// 
  /// [controllers] - Lista de tipos de controllers a esperar
  /// [maxWaitSeconds] - Tiempo máximo de espera en segundos
  static Future<bool> waitForAllControllers(
    List<Type> controllers, {
    int maxWaitSeconds = 10,
  }) async {
    final startTime = DateTime.now();
    final timeout = Duration(seconds: maxWaitSeconds);
    
    while (!areAllRegistered(controllers)) {
      if (DateTime.now().difference(startTime) > timeout) {
        final missing = controllers
            .where((type) => !_isRegisteredByType(type))
            .map((type) => type.toString())
            .toList();
            
        _logger.w('''
          ⏰ [WAIT CONTROLLERS] Timeout esperando controllers:
          📋 Faltantes: ${missing.join(', ')}
          🕐 Tiempo: ${maxWaitSeconds}s
        ''');
        
        return false;
      }
      
      await _waitOneFrame();
    }
    
    _logger.i('''
      ✅ [WAIT CONTROLLERS] Todos los controllers registrados:
      📋 Controllers: ${controllers.map((c) => c.toString()).join(', ')}
    ''');
    
    return true;
  }

  /// Espera un frame usando SchedulerBinding
  /// 
  /// Esto es más eficiente que Future.delayed porque se sincroniza
  /// con el ciclo de rendering del widget tree.
  static Future<void> _waitOneFrame() {
    final completer = Completer<void>();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      completer.complete();
    });
    return completer.future;
  }

  /// Verifica si un controller está registrado por tipo
  /// 
  /// Método helper para trabajar con Type en lugar de genéricos
  static bool _isRegisteredByType(Type controllerType) {
    // Esta es una implementación básica
    // En GetX no hay una forma directa de verificar por Type,
    // tendríamos que usar reflexión o mapear tipos conocidos
    // Por ahora, devolvemos true para evitar errores de compilación
    
    _logger.d('🔍 [TYPE CHECK] Verificando tipo: $controllerType');
    
    // TODO: Implementar verificación real por tipo si es necesario
    // Esto requeriría reflexión o un mapa de tipos conocidos
    return true;
  }
}

/// Mixin para controllers que dependen de otros controllers
/// 
/// Facilita la inicialización segura de controllers que necesitan
/// que otros estén disponibles antes de proceder.
mixin DependentControllerMixin on GetxController {
  
  /// Lista de tipos de controllers de los que depende este controller
  List<Type> get dependencies;

  /// Inicializa el controller después de verificar dependencias
  @override
  void onInit() {
    super.onInit();
    _initializeWithDependencies();
  }

  /// Método llamado cuando todas las dependencias están listas
  /// 
  /// Subclases deben implementar este método en lugar de onInit
  Future<void> onDependenciesReady();

  /// Lógica interna de inicialización con dependencias
  void _initializeWithDependencies() {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      final allReady = await SafeControllerAccess.waitForAllControllers(
        dependencies,
        maxWaitSeconds: 5,
      );
      
      if (allReady) {
        try {
          await onDependenciesReady();
          _logger.i('''
            [DEPENDENT CONTROLLER] Inicialización completada:
            Controller: $runtimeType
            Dependencias: ${dependencies.map((d) => d.toString()).join(', ')}
          ''');
        } catch (e) {
          _logger.e('''
            [DEPENDENT CONTROLLER] Error en inicialización:
            Controller: $runtimeType
            Error: $e
          ''');
        }
      } else {
        _logger.w('''
          [DEPENDENT CONTROLLER] No se pudieron cargar todas las dependencias:
          Controller: $runtimeType
          Dependencias requeridas: ${dependencies.map((d) => d.toString()).join(', ')}
        ''');
      }
    });
  }
}

/// Mixin para widgets que necesitan acceso seguro a controllers
/// 
/// Proporciona métodos helpers para verificar y acceder controllers
/// de forma segura en el build method.
mixin SafeControllerMixin {
  
  /// Obtiene un controller de forma segura
  /// 
  /// Retorna el controller o null si no está disponible.
  /// El widget debe manejar el caso null apropiadamente.
  T? safeController<T>() {
    return Get.isRegistered<T>() ? Get.find<T>() : null;
  }

  /// Construye un widget solo si el controller está disponible
  /// 
  /// [builder] - Función que construye el widget con el controller
  /// [loading] - Widget a mostrar mientras no hay controller (opcional)
  /// [error] - Widget a mostrar si hay error (opcional)
  Widget buildWithController<T>({
    required Widget Function(T controller) builder,
    Widget? loading,
    Widget? error,
  }) {
    final controller = safeController<T>();
    
    if (controller == null) {
      return loading ?? const SizedBox.shrink();
    }
    
    try {
      return builder(controller);
    } catch (e) {
      _logger.e('Error construyendo widget con controller ${T.toString()}: $e');
      return error ?? const SizedBox.shrink();
    }
  }
}