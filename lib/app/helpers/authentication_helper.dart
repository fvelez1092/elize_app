import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/providers/representative/user_provider.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// AUTHENTICATION HELPER - Gestión de autenticación y sesión
// ═══════════════════════════════════════════════════════════════════════════════

/// Helper para gestión de autenticación, sesiones y logout
///
/// Este módulo centraliza todas las operaciones relacionadas con:
/// - Cierre de sesión seguro
/// - Gestión de tokens
/// - Limpieza de datos de sesión
/// - Integración con OneSignal
class AuthenticationHelper {
  // ═══════════════════════════════════════════════════════════════════════════════
  // GESTIÓN DE LOGOUT
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Cierra la sesión del usuario actual de forma segura
  ///
  /// Proceso completo de logout:
  /// 1. Marca el estado de logout en GlobalMemory
  /// 2. Muestra indicador de carga (opcional)
  /// 3. Obtiene el token del almacenamiento local
  /// 4. Llama al endpoint de logout en el servidor
  /// 5. Limpia la memoria global y datos locales
  /// 6. Muestra mensaje de confirmación (opcional)
  /// 7. Redirige al login
  ///
  /// Parámetros:
  /// - [text]: Mensaje opcional a mostrar al usuario tras el logout
  /// - [showLoading]: Si debe mostrar un indicador de carga durante el proceso
  ///
  /// Ejemplo de uso:
  /// ```dart
  /// // Logout simple
  /// await AuthenticationHelper.logout();
  ///
  /// // Logout con mensaje personalizado
  /// await AuthenticationHelper.logout(
  ///   text: "Su sesión ha expirado",
  ///   showLoading: true
  /// );
  /// ```
  static Future<void> logout({
    String? text,
    bool showLoading = true,
  }) async {
    try {
      // Marcar estado de logout
      GlobalMemory.to.isLogout = true;

      // Mostrar indicador de carga
      if (showLoading) {
        await EasyLoading.show(
          dismissOnTap: false,
          status: 'Cerrando sesión...',
          maskType: EasyLoadingMaskType.black,
        );
      }

      // Obtener token del almacenamiento local
      var token = GlobalMemory.to.box.read("token");
      await 1.delay(); // Pequeña pausa para UX

      // Llamar endpoint de logout si hay token válido
      if (token != null) {
        await _performServerLogout(token);
      }

      // Ocultar indicador de carga
      if (showLoading) {
        await EasyLoading.dismiss();
      }

      // Limpiar datos locales y memoria global
      await GlobalMemory.to.logout();

      // Mostrar mensaje de confirmación si se proporcionó
      if (text != null) {
        showSnackBar(text, type: TypeSnackBar.warning);
      }

      // TODO: Implementar redirección al login
      // await Get.offAllNamed(Routes.login);
    } catch (e) {
      // En caso de error, asegurar que se limpien los datos locales
      if (showLoading) {
        await EasyLoading.dismiss();
      }

      await GlobalMemory.to.logout();

      if (kDebugMode) {
        print('Error durante logout: $e');
      }

      // Mostrar mensaje de error o el mensaje personalizado
      showSnackBar(
        text ?? "Error al cerrar sesión, pero se ha limpiado la sesión local",
        type: TypeSnackBar.warning,
      );
    }
  }

  /// Realiza el logout en el servidor
  ///
  /// Método privado que maneja la comunicación con el servidor
  /// para invalidar el token de forma segura.
  static Future<void> _performServerLogout(String token) async {
    try {
      await Get.find<UserProvider>().logout(
        idpersona: GlobalMemory.to.institution.idpersona,
        token: token,
        idinstitucion: GlobalMemory.to.institution.idinstitucion,
        serie: GlobalMemory.to.userIdDevice ?? "",
      );
    } catch (e) {
      // Si falla el logout del servidor, continuar con la limpieza local
      if (kDebugMode) {
        print('Error en logout del servidor: $e');
      }
      // No relanzamos la excepción para permitir limpieza local
    }
  }

  // ═══════════════════════════════════════════════════════════════════════════════
  // GESTIÓN DE TOKENS
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Obtiene el token actual del almacenamiento local
  ///
  /// Retorna:
  /// - String con el token si existe
  /// - null si no hay token almacenado
  static String? getCurrentToken() {
    try {
      return GlobalMemory.to.box.read("token");
    } catch (e) {
      if (kDebugMode) {
        print('Error al obtener token: $e');
      }
      return null;
    }
  }

  /// Guarda un nuevo token en el almacenamiento local
  ///
  /// Parámetros:
  /// - [token]: Token a almacenar
  ///
  /// Retorna:
  /// - true si se guardó exitosamente
  /// - false si hubo un error
  static Future<bool> saveToken(String token) async {
    try {
      await GlobalMemory.to.box.write("token", token);
      return true;
    } catch (e) {
      if (kDebugMode) {
        print('Error al guardar token: $e');
      }
      return false;
    }
  }

  /// Verifica si existe un token válido
  ///
  /// Retorna:
  /// - true si hay un token no nulo y no vacío
  /// - false en caso contrario
  static bool hasValidToken() {
    final token = getCurrentToken();
    return token != null && token.isNotEmpty;
  }

  /// Limpia el token del almacenamiento local
  ///
  /// Útil para forzar la invalidación local del token
  static Future<void> clearToken() async {
    try {
      await GlobalMemory.to.box.remove("token");
    } catch (e) {
      if (kDebugMode) {
        print('Error al limpiar token: $e');
      }
    }
  }

  // ═══════════════════════════════════════════════════════════════════════════════
  // VALIDACIÓN DE SESIÓN
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Verifica si la sesión actual es válida
  ///
  /// Realiza validaciones básicas de:
  /// - Existencia de token
  /// - Estado de logout en GlobalMemory
  /// - Datos básicos de institución
  ///
  /// Retorna:
  /// - true si la sesión parece válida
  /// - false si falta información crítica
  static bool isSessionValid() {
    // Verificar si está marcado como logout
    if (GlobalMemory.to.isLogout) {
      return false;
    }

    // Verificar token
    if (!hasValidToken()) {
      return false;
    }

    // Verificar datos básicos de institución
    try {
      final institution = GlobalMemory.to.institution;
      return institution.idpersona > 0 && institution.idinstitucion > 0;
    } catch (e) {
      if (kDebugMode) {
        print('Error al validar datos de institución: $e');
      }
      return false;
    }
  }

  /// Fuerza la validación de sesión y logout si es inválida
  ///
  /// Método de conveniencia que verifica la sesión y realiza
  /// logout automático si encuentra inconsistencias.
  ///
  /// Parámetros:
  /// - [showMessage]: Si mostrar mensaje al usuario en caso de logout forzado
  ///
  /// Retorna:
  /// - true si la sesión es válida
  /// - false si se realizó logout forzado
  static Future<bool> validateAndCleanSession({
    bool showMessage = true,
  }) async {
    if (isSessionValid()) {
      return true;
    }

    // Realizar logout forzado
    await logout(
      text: showMessage ? "Sesión inválida, cerrando sesión" : null,
      showLoading: false,
    );

    return false;
  }
}
