// ═══════════════════════════════════════════════════════════════════════════════
// API CONSTANTS - Configuración de endpoints y URLs
// ═══════════════════════════════════════════════════════════════════════════════

/// Constantes para configuración de API y endpoints del sistema Elize
///
/// Este archivo centraliza todas las URLs y endpoints utilizados en la aplicación,
/// organizados por módulos y funcionalidades específicas.
library;

// ═══════════════════════════════════════════════════════════════════════════════
// CONFIGURACIÓN BASE DE API
// ═══════════════════════════════════════════════════════════════════════════════

/// URLs base para las APIs del sistema
class ApiConfig {
  /// URL base para ambiente de testing
  static const String testUrl = 'https://test.api.elize.com.ec';
  // static const String testUrl =
  //     'https://commonly-mesh-charter-download.trycloudflare.com';
  // static const String testUrl = 'http://192.168.100.214:3100';

  /// URL base para ambiente de producción
  static const String productionUrl = 'https://api.elize.com.ec';
  // static const String productionUrl = 'http://192.168.100.214:3100';

  /// URL base para archivos y recursos estáticos
  static const String filesUrl = 'https://storage.googleapis.com/elize-app';

  /// Configuración de timeouts y límites
  static const int timeout = 60; // Timeout en segundos para requests HTTP
  static const int maxFileSize = 30 * 1024 * 1024; // Peso máximo: 30MB
}

// ═══════════════════════════════════════════════════════════════════════════════
// ENDPOINTS - MÓDULO REPRESENTANTE
// ═══════════════════════════════════════════════════════════════════════════════

/// Endpoints para funcionalidades de representantes de estudiantes
class RepresentativeEndpoints {
  /// Gestión de usuarios
  static const String user = '/usuarios';

  /// Comunicaciones
  static const String communication = '/comunicaciones';
  static const String communicationChat = '/comunicaciones/respuestas';
  static const String communicationReceptorsPersonal =
      '/comunicaciones/personal';
  static const String schoolSupplies = '/comunicaciones/mis-utiles-escolares';

  /// Aula virtual
  static const String classRoom = '/aula';
  static const String classRoomResume = '/aula/resumen-clase';
  static const String tasks = '/aula/mostrar-tareas';
  static const String activities = '/aula/mostrar-actividades';
  static const String refreshActivities = '/aula/actualizar-actividad';
  static const String pendingActivities =
      '/aula/mostrar-actividades-pendientes';
  static const String resources = '/aula/mostrar-recursos';

  /// Calificaciones
  static const String partials = '/calificaciones/ver-parciales';
  static const String notes = '/calificaciones/ver-notas';
  static const String previewNotes = '/calificaciones/ver-promedios-preview';

  /// Otros módulos
  static const String calendar = '/calendario/ver-eventos';
  static const String billing = '/billetera';
  static const String justifications = '/justificaciones';
  static const String institutionalRepository = '/representante/repositorio';
  static const String classSchedule = '/horarios/resumen';
}

// ═══════════════════════════════════════════════════════════════════════════════
// ENDPOINTS - MÓDULO ESTUDIANTE
// ═══════════════════════════════════════════════════════════════════════════════

/// Endpoints específicos para funcionalidades de estudiantes
class StudentEndpoints {
  /// Gestión de usuarios
  static const String user = '/usuarios/estudiante';

  /// Comunicaciones
  static const String communication = '/estudiante/comunicaciones';
  static const String schoolSupplies =
      '/estudiante/comunicaciones/mis-utiles-escolares';

  /// Aula virtual
  static const String classRoom = '/estudiante/aula';
  static const String classRoomResume = '/estudiante/aula/resumen-clase';
  static const String tasks = '/estudiante/aula/mostrar-tareas';
  static const String activities = '/estudiante/aula/mostrar-actividades';
  static const String refreshActivities =
      '/estudiante/aula/actualizar-actividad';
  static const String pendingActivities =
      '/estudiante/aula/mostrar-actividades-pendientes';
  static const String resources = '/estudiante/aula/mostrar-recursos';

  /// Calificaciones
  static const String partials = '/estudiante/calificaciones/ver-parciales';
  static const String notes = '/estudiante/calificaciones/ver-notas';

  /// Otros módulos
  static const String calendar = '/estudiante/calendario/ver-eventos';
  static const String institutionalRepository = '/estudiante/repositorio';
  static const String classSchedule = '/estudiante/horarios/resumen';
}

// ═══════════════════════════════════════════════════════════════════════════════
// ENDPOINTS - MÓDULO PERSONAL
// ═══════════════════════════════════════════════════════════════════════════════

/// Endpoints para funcionalidades del personal educativo
class PersonalEndpoints {
  /// Gestión de usuarios
  static const String user = '/usuarios/personal';
  static const String home = '/personal/principal';
  static const String partialCourse = '/personal/varios';

  /// Gestión del aula
  static const String subjectResume = '/personal/aula/resumen';
  static const String activities = '/personal/aula/actividades';
  static const String studentPicker = '/personal/aula/actividades/estudiantes';
  static const String qualifications = '/personal/aula/calificaciones';
  static const String resources = '/personal/aula/recursos';

  /// Asistencias
  static const String initialAttendance = '/personal/aula/asistencias';
  static const String dailyAttendance = '/personal/aula/asistencias/diarias';

  /// Comunicaciones
  static const String communication = '/personal/comunicacion';
  static const String communicationChat = '/personal/comunicacion/respuestas';
  static const String communicationRepresentative = '/comunicaciones';
  static const String communicationChatRepresentative =
      '/personal/comunicacion/respuestas';
}

// ═══════════════════════════════════════════════════════════════════════════════
// HELPER CLASS PARA CONSTRUCCIÓN DE URLS
// ═══════════════════════════════════════════════════════════════════════════════

/// Clase helper para construir URLs completas
class UrlBuilder {
  /// Construye una URL completa para ambiente de testing
  static String buildTestUrl(String endpoint) {
    return '${ApiConfig.testUrl}$endpoint';
  }

  /// Construye una URL completa para ambiente de producción
  static String buildProductionUrl(String endpoint) {
    return '${ApiConfig.productionUrl}$endpoint';
  }

  /// Construye una URL completa para archivos
  static String buildFileUrl(String filePath) {
    return '${ApiConfig.filesUrl}/$filePath';
  }
}
