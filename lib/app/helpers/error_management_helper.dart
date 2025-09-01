import 'package:elize/app/data/providers/global/user_provider.dart';
import 'package:elize/app/helpers/logger_profile.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:get/get.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// ERROR MANAGEMENT HELPER - Gestión de errores y logging
// ═══════════════════════════════════════════════════════════════════════════════

final logger = getLogger('ErrorManagementHelper');

/// Niveles de logging disponibles
enum LogLevel {
  debug,
  info,
  warning,
  error,
  fatal,
}

/// Categorías de errores para clasificación
enum ErrorCategory {
  network,
  authentication,
  dataProcessing,
  userInterface,
  business,
  system,
  unknown,
}

/// Helper para gestión centralizada de errores y logging
///
/// Este módulo proporciona funcionalidades para:
/// - Captura y envío de errores al servidor
/// - Logging centralizado con diferentes niveles
/// - Formateo de errores para debugging
/// - Gestión de errores de red y API
/// - Preparación para integración futura con loggers avanzados
class ErrorManagementHelper {
  // ═══════════════════════════════════════════════════════════════════════════════
  // CONSTANTES
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Mapeo de niveles a strings legibles
  static const Map<LogLevel, String> logLevelNames = {
    LogLevel.debug: 'DEBUG',
    LogLevel.info: 'INFO',
    LogLevel.warning: 'WARNING',
    LogLevel.error: 'ERROR',
    LogLevel.fatal: 'FATAL',
  };

  // ═══════════════════════════════════════════════════════════════════════════════
  // ENVÍO DE ERRORES AL SERVIDOR
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Envía información detallada de errores al servidor para monitoreo centralizado
  ///
  /// Esta función permite el tracking y análisis de errores en producción,
  /// facilitando el debugging y mejora continua de la aplicación.
  ///
  /// Parámetros requeridos:
  /// - [error]: Mensaje principal del error
  /// - [action]: Acción específica que causó el error
  /// - [process]: Proceso o módulo donde ocurrió el error
  /// - [token]: Token de autenticación del usuario
  ///
  /// Parámetros opcionales:
  /// - [stackTrace]: Stack trace completo del error
  /// - [category]: Categoría del error para clasificación
  /// - [additionalData]: Datos adicionales relevantes (JSON)
  /// - [userId]: ID del usuario que experimentó el error
  /// - [deviceInfo]: Información del dispositivo
  ///
  /// Ejemplo de uso:
  /// ```dart
  /// try {
  ///   // Código que puede fallar
  ///   await riskyOperation();
  /// } catch (e, stackTrace) {
  ///   await ErrorManagementHelper.reportErrorToServer(
  ///     error: e.toString(),
  ///     stackTrace: stackTrace.toString(),
  ///     action: "load_user_data",
  ///     process: "authentication",
  ///     token: userToken,
  ///     category: ErrorCategory.network,
  ///   );
  /// }
  /// ```
  static Future<void> reportErrorToServer({
    required String error,
    required String action,
    required String process,
    required String token,
    String? stackTrace,
    ErrorCategory category = ErrorCategory.unknown,
    Map<String, dynamic>? additionalData,
    int? userId,
    String? deviceInfo,
  }) async {
    try {
      // Construir mensaje completo de error
      final fullErrorMessage = _buildFullErrorMessage(
        error: error,
        stackTrace: stackTrace,
        category: category,
        additionalData: additionalData,
        userId: userId,
        deviceInfo: deviceInfo,
      );

      // Enviar al servidor a través del UserProvider
      await Get.find<UserProvider>().saveError(
        messageError: fullErrorMessage,
        action: action,
        proceso: process,
        token: token,
      );

      // Log local en modo debug
      if (kDebugMode) {
        _logToConsole(
          LogLevel.info,
          'Error reportado al servidor',
          details: 'Action: $action, Process: $process',
        );
      }
    } catch (e) {
      // Si falla el envío al servidor, al menos logear localmente
      if (kDebugMode) {
        _logToConsole(
          LogLevel.error,
          'Error enviando reporte al servidor',
          details: e.toString(),
        );

        // También logear el error original que se intentaba reportar
        _logToConsole(
          LogLevel.error,
          'Error original no reportado',
          details: '$action - $process: $error',
        );
      }
    }
  }

  /// Construye el mensaje completo de error con todos los detalles
  static String _buildFullErrorMessage({
    required String error,
    String? stackTrace,
    ErrorCategory category = ErrorCategory.unknown,
    Map<String, dynamic>? additionalData,
    int? userId,
    String? deviceInfo,
  }) {
    final buffer = StringBuffer();

    // Información básica del error
    buffer.writeln('ERROR: $error');
    buffer.writeln('CATEGORY: ${category.name.toUpperCase()}');
    buffer.writeln('TIMESTAMP: ${DateTime.now().toIso8601String()}');

    // Información del usuario si está disponible
    if (userId != null) {
      buffer.writeln('USER_ID: $userId');
    }

    // Información del dispositivo si está disponible
    if (deviceInfo != null) {
      buffer.writeln('DEVICE: $deviceInfo');
    }

    // Datos adicionales si están disponibles
    if (additionalData != null && additionalData.isNotEmpty) {
      buffer.writeln('ADDITIONAL_DATA:');
      additionalData.forEach((key, value) {
        buffer.writeln('  $key: $value');
      });
    }

    // Stack trace si está disponible
    if (stackTrace != null && stackTrace.isNotEmpty) {
      buffer.writeln('STACK_TRACE:');
      buffer.writeln(stackTrace);
    }

    return buffer.toString();
  }

  // ═══════════════════════════════════════════════════════════════════════════════
  // LOGGING LOCAL
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Realiza logging local con diferentes niveles de importancia
  ///
  /// Este método proporciona logging estructurado que puede ser:
  /// - Mostrado en consola durante desarrollo
  /// - Enviado a servicios de logging externos
  /// - Almacenado localmente para debugging
  ///
  /// Parámetros:
  /// - [level]: Nivel de importancia del log
  /// - [message]: Mensaje principal
  /// - [details]: Detalles adicionales opcionales
  /// - [category]: Categoría para filtrado
  ///
  /// Ejemplo:
  /// ```dart
  /// ErrorManagementHelper.log(
  ///   LogLevel.warning,
  ///   "Token expirando pronto",
  ///   details: "Expira en 5 minutos",
  ///   category: ErrorCategory.authentication,
  /// );
  /// ```
  static void log(
    LogLevel level,
    String message, {
    String? details,
    ErrorCategory? category,
    Map<String, dynamic>? metadata,
  }) {
    // Solo mostrar en consola durante desarrollo
    if (kDebugMode) {
      _logToConsole(level, message, details: details);
    }

    // TODO: Aquí se puede integrar con logger packages como:
    // - logger
    // - diologger
    // - firebase_crashlytics
    // - sentry_flutter

    // TODO: También se puede implementar almacenamiento local
    // para logs importantes que se envían después
  }

  /// Métodos de conveniencia para diferentes niveles de log
  static void debug(String message, {String? details}) {
    log(LogLevel.debug, message, details: details);
  }

  static void info(String message, {String? details}) {
    log(LogLevel.info, message, details: details);
  }

  static void warning(String message, {String? details}) {
    log(LogLevel.warning, message, details: details);
  }

  static void error(String message, {String? details}) {
    log(LogLevel.error, message, details: details);
  }

  static void fatal(String message, {String? details}) {
    log(LogLevel.fatal, message, details: details);
  }

  /// Log interno para consola con formato consistente
  static void _logToConsole(
    LogLevel level,
    String message, {
    String? details,
  }) {
    final timestamp = DateTime.now().toIso8601String();
    final levelName = logLevelNames[level] ?? 'UNKNOWN';

    logger.e('[$timestamp] [$levelName] $message');

    if (details != null && details.isNotEmpty) {
      logger.e('  Details: $details');
    }
  }

  // ═══════════════════════════════════════════════════════════════════════════════
  // MANEJO DE ERRORES ESPECÍFICOS
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Maneja errores de red de forma estandarizada
  ///
  /// Categoriza automáticamente errores comunes de red y
  /// proporciona mensajes user-friendly.
  static Future<void> handleNetworkError({
    required Exception error,
    required String action,
    required String process,
    String? token,
    bool reportToServer = true,
  }) async {
    String userMessage;
    String technicalMessage = error.toString();

    // Categorizar el error de red
    if (technicalMessage.contains('SocketException')) {
      userMessage = 'Sin conexión a internet';
    } else if (technicalMessage.contains('TimeoutException')) {
      userMessage = 'La conexión tardó demasiado';
    } else if (technicalMessage.contains('FormatException')) {
      userMessage = 'Error en el formato de datos';
    } else {
      userMessage = 'Error de conexión';
    }

    // Log local
    ErrorManagementHelper.error('Error de red: $userMessage',
        details: technicalMessage);

    // Reportar al servidor si se requiere y hay token
    if (reportToServer && token != null) {
      await reportErrorToServer(
        error: technicalMessage,
        action: action,
        process: process,
        token: token,
        category: ErrorCategory.network,
        additionalData: {
          'user_message': userMessage,
          'error_type': 'network_error',
        },
      );
    }
  }

  /// Maneja errores de autenticación
  static Future<void> handleAuthenticationError({
    required Exception error,
    required String action,
    String? token,
  }) async {
    final technicalMessage = error.toString();

    warning('Error de autenticación', details: technicalMessage);

    if (token != null) {
      await reportErrorToServer(
        error: technicalMessage,
        action: action,
        process: 'authentication',
        token: token,
        category: ErrorCategory.authentication,
      );
    }
  }

  /// Maneja errores de validación de datos
  static void handleValidationError({
    required String field,
    required String message,
    Map<String, dynamic>? formData,
  }) {
    warning('Error de validación en $field: $message');

    // TODO: Implementar reporte de errores de validación
    // para mejorar UX basado en errores comunes
  }

  // ═══════════════════════════════════════════════════════════════════════════════
  // UTILIDADES DE DEBUGGING
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Formatea una excepción para logging legible
  static String formatException(dynamic exception, [StackTrace? stackTrace]) {
    final buffer = StringBuffer();

    buffer.writeln('Exception: ${exception.runtimeType}');
    buffer.writeln('Message: $exception');

    if (stackTrace != null) {
      buffer.writeln('Stack Trace:');
      buffer.writeln(stackTrace.toString());
    }

    return buffer.toString();
  }

  /// Genera un ID único para rastrear errores específicos
  static String generateErrorId() {
    final now = DateTime.now();
    final timestamp = now.millisecondsSinceEpoch;
    return 'ERR_${timestamp}_${now.microsecond}';
  }

  /// Verifica si un error debe ser reportado al servidor
  ///
  /// Algunos errores pueden ser demasiado frecuentes o no críticos
  /// para reportar en cada ocurrencia.
  static bool shouldReportError(ErrorCategory category, String errorMessage) {
    // No reportar errores de validación menores
    if (category == ErrorCategory.userInterface &&
        errorMessage.toLowerCase().contains('validation')) {
      return false;
    }

    // No reportar errores de red muy frecuentes en modo debug
    if (kDebugMode &&
        category == ErrorCategory.network &&
        errorMessage.contains('SocketException')) {
      return false;
    }

    // Reportar todos los demás errores
    return true;
  }

  // ═══════════════════════════════════════════════════════════════════════════════
  // PREPARACIÓN PARA LOGGERS AVANZADOS
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Placeholder para configuración futura de logger packages
  ///
  /// Este método puede ser expandido para configurar:
  /// - Logger package de pub.dev
  /// - Firebase Crashlytics
  /// - Sentry
  /// - LogRocket
  /// - Otros servicios de monitoreo
  static Future<void> configureAdvancedLogging() async {
    if (kDebugMode) {
      info(
          'Configuración de logging avanzado disponible para implementación futura');
    }

    // TODO: Implementar configuración de logger package
    // TODO: Configurar Firebase Crashlytics
    // TODO: Configurar Sentry
    // TODO: Configurar niveles de log por ambiente
  }

  /// Placeholder para envío de logs en lotes
  ///
  /// Para optimizar el rendimiento, los logs pueden ser enviados
  /// en lotes periódicos en lugar de uno por uno.
  static Future<void> flushPendingLogs() async {
    // TODO: Implementar envío de logs pendientes
    // TODO: Implementar compresión de logs
    // TODO: Implementar retry logic para logs fallidos
  }
}
