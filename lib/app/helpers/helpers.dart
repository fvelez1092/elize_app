// ═══════════════════════════════════════════════════════════════════════════════
// HELPERS INDEX - Exportaciones centralizadas de todos los helpers
// ═══════════════════════════════════════════════════════════════════════════════

/// Archivo índice para importar todos los helpers de forma organizada
///
/// Este archivo permite importar múltiples helpers con una sola línea:
/// ```dart
/// import 'package:elize/app/data/helpers/helpers.dart';
/// ```
///
/// O importar helpers específicos:
/// ```dart
/// import 'package:elize/app/data/helpers/helpers.dart' show FormatHelper, AuthenticationHelper;
/// ```
library;

// ═══════════════════════════════════════════════════════════════════════════════
// CONFIGURACIÓN Y CONSTANTES
// ═══════════════════════════════════════════════════════════════════════════════

/// Configuración de API y endpoints organizados por módulos
export 'api_constants.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// GESTIÓN DE AUTENTICACIÓN Y SESIÓN
// ═══════════════════════════════════════════════════════════════════════════════

/// Helper para logout, gestión de tokens y validación de sesión
export 'authentication_helper.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// INICIALIZACIÓN Y CARGA DE DATOS
// ═══════════════════════════════════════════════════════════════════════════════

/// Helper para carga inicial de módulos y configuración de usuario
export 'data_initialization_helper.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// GESTIÓN DE ERRORES Y LOGGING
// ═══════════════════════════════════════════════════════════════════════════════

/// Helper para manejo centralizado de errores y logging
export 'error_management_helper.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// UTILIDADES DE FORMATO Y TIEMPO
// ═══════════════════════════════════════════════════════════════════════════════

/// Helper para formateo de fechas, tiempo y valores numéricos
export 'format_helper.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// DOCUMENTACIÓN Y GUÍAS DE USO
// ═══════════════════════════════════════════════════════════════════════════════

/// ## Guía de Uso de Helpers
/// 
/// ### 1. ApiConstants
/// ```dart
/// // Usar endpoints organizados por módulo
/// final url = ApiConfig.buildProductionUrl(StudentEndpoints.classRoom);
/// ```
/// 
/// ### 2. AuthenticationHelper
/// ```dart
/// // Logout seguro
/// await AuthenticationHelper.logout(text: "Sesión expirada");
/// 
/// // Validar sesión
/// final isValid = AuthenticationHelper.isSessionValid();
/// ```
/// 
/// ### 3. DataInitializationHelper
/// ```dart
/// // Cargar datos iniciales
/// final response = await DataInitializationHelper.fetchInitialData(
///   institutionId: 123,
///   accessTypeId: 2,
///   accessTypeName: "representante",
///   // ... otros parámetros
/// );
/// ```
/// 
/// ### 4. ErrorManagementHelper
/// ```dart
/// // Reportar error al servidor
/// await ErrorManagementHelper.reportErrorToServer(
///   error: e.toString(),
///   action: "load_data",
///   process: "initialization",
///   token: token,
/// );
/// 
/// // Logging local
/// ErrorManagementHelper.warning("Operación tardó más de lo esperado");
/// ```
/// 
/// ### 5. FormatHelper
/// ```dart
/// // Formatear fechas
/// final dateText = FormatHelper.formatDateLong(date: DateTime.now());
/// 
/// // Calcular tiempo transcurrido
/// final timeData = FormatHelper.calculateTimeDistance(
///   targetDate,
///   DateTime.now()
/// );
/// 
/// // Limpiar números
/// final cleanNumber = FormatHelper.cleanNumberString(5.0); // "5"
/// ```
/// 
/// ## Patrones de Uso Recomendados
/// 
/// ### Error Handling Completo
/// ```dart
/// try {
///   final result = await riskyOperation();
///   ErrorManagementHelper.info("Operación exitosa");
///   return result;
/// } catch (e, stackTrace) {
///   await ErrorManagementHelper.reportErrorToServer(
///     error: e.toString(),
///     stackTrace: stackTrace.toString(),
///     action: "risky_operation",
///     process: "business_logic",
///     token: AuthenticationHelper.getCurrentToken()!,
///   );
///   
///   // Mostrar mensaje user-friendly
///   showErrorDialog("Error en la operación");
///   rethrow;
/// }
/// ```
/// 
/// ### Validación de Sesión en Páginas
/// ```dart
/// class MyPage extends StatefulWidget {
///   @override
///   void initState() {
///     super.initState();
///     _validateSession();
///   }
///   
///   Future<void> _validateSession() async {
///     final isValid = await AuthenticationHelper.validateAndCleanSession();
///     if (!isValid) {
///       // El usuario fue redirigido al login automáticamente
///       return;
///     }
///     // Continuar con la inicialización de la página
///   }
/// }
/// ```
/// 
/// ### Formateo Consistente de Fechas
/// ```dart
/// class DateDisplay extends StatelessWidget {
///   final DateTime date;
///   final bool isShort;
///   
///   const DateDisplay({required this.date, this.isShort = false});
///   
///   @override
///   Widget build(BuildContext context) {
///     final formattedDate = isShort
///         ? FormatHelper.formatDateShort(date: date)
///         : FormatHelper.formatDateLong(date: date);
///         
///     return Text(formattedDate);
///   }
/// }
/// ```
