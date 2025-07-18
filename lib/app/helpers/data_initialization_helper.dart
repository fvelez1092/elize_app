import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/data/models/representative/login_response_model.dart';
import 'package:elize/app/data/providers/modules_provider.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:logger/logger.dart';

final _logger = Logger();


// ═══════════════════════════════════════════════════════════════════════════════
// DATA INITIALIZATION HELPER - Gestión de datos iniciales y módulos
// ═══════════════════════════════════════════════════════════════════════════════

/// Helper para la inicialización y carga de datos del usuario
///
/// Este módulo centraliza todas las operaciones relacionadas con:
/// - Carga inicial de módulos del usuario
/// - Configuración de tokens y OneSignal
/// - Gestión de representantes y estudiantes
/// - Configuración específica por tipo de usuario
class DataInitializationHelper {
  // ═══════════════════════════════════════════════════════════════════════════════
  // CONFIGURACIÓN DE DATOS INICIALES
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Obtiene los datos iniciales del usuario y configura la sesión completa
  ///
  /// Esta función es el punto central para la inicialización de datos después
  /// del login. Realiza múltiples operaciones críticas:
  ///
  /// 1. Obtiene módulos disponibles para el usuario
  /// 2. Configura token de autenticación
  /// 3. Registra el dispositivo en OneSignal
  /// 4. Configura datos específicos según tipo de usuario
  /// 5. Sincroniza representantes (si aplica)
  ///
  /// Parámetros requeridos:
  /// - [institutionId]: ID de la institución educativa
  /// - [accessTypeId]: Tipo de acceso numérico (1=estudiante, 2=representante, 3=personal)
  /// - [accessTypeName]: Nombre del tipo de acceso
  /// - [personId]: ID de la persona autenticada
  /// - [periodId]: ID del período académico activo
  /// - [deviceSerial]: Identificador único del dispositivo
  ///
  /// Parámetros opcionales:
  /// - [studentPersonId]: ID del estudiante (requerido para representantes)
  /// - [roleIndex]: Índice del rol seleccionado (para personal)
  /// - [periodIndex]: Índice del período seleccionado
  /// - [showLoading]: Mostrar indicador de carga
  /// - [isFirstAccess]: Si es el primer acceso desde login
  /// - [switchingToRepresentative]: Si se está cambiando a vista de representante
  ///
  /// Retorna:
  /// - [ModulesResponse]: Respuesta del servidor con módulos y configuración
  ///
  /// Ejemplo de uso:
  /// ```dart
  /// final response = await DataInitializationHelper.fetchInitialData(
  ///   institutionId: 123,
  ///   accessTypeId: 2,
  ///   accessTypeName: "representante",
  ///   personId: 456,
  ///   periodId: 789,
  ///   deviceSerial: "ABC123",
  ///   studentPersonId: 101,
  ///   isFirstAccess: true,
  /// );
  /// ```
  static Future<ModulesResponse> fetchInitialData({
    required int institutionId,
    required int accessTypeId,
    required String accessTypeName,
    required int personId,
    required int periodId,
    required String deviceSerial,
    int? studentPersonId,
    int? roleIndex,
    int? periodIndex,
    bool showLoading = true,
    bool isFirstAccess = false,
    bool switchingToRepresentative = false,
  }) async {
    try {
      // Mostrar indicador de carga
      if (showLoading) {
        await _showLoadingIndicator();
      }

      // Obtener módulos del servidor
      final response = await _fetchModulesFromServer(
        institutionId: institutionId,
        accessTypeId: accessTypeId,
        accessTypeName: accessTypeName,
        personId: personId,
        periodId: periodId,
        studentPersonId: studentPersonId,
        roleIndex: roleIndex,
        periodIndex: periodIndex,
        deviceSerial: deviceSerial,
        isFirstAccess: isFirstAccess,
      );

      // Configurar token y notificaciones si la respuesta es exitosa
      if (response.ok) {
        await _configureTokenAndNotifications(response.token);
      }

      // Configurar datos específicos según tipo de usuario
      await _configureUserSpecificData(
        response: response,
        studentPersonId: studentPersonId,
        roleIndex: roleIndex,
        periodIndex: periodIndex,
        switchingToRepresentative: switchingToRepresentative,
      );

      // Ocultar indicador de carga
      if (showLoading) {
        await EasyLoading.dismiss();
      }

      return response;
    } catch (e) {
      // Asegurar que se oculte el loading en caso de error
      if (showLoading) {
        await EasyLoading.dismiss();
      }
      rethrow;
    }
  }

  // ═══════════════════════════════════════════════════════════════════════════════
  // MÉTODOS PRIVADOS DE APOYO
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Muestra el indicador de carga
  static Future<void> _showLoadingIndicator() async {
    await EasyLoading.show(
      dismissOnTap: false,
      status: 'Cargando...',
      maskType: EasyLoadingMaskType.black,
    );
  }

  /// Obtiene los módulos desde el servidor
  static Future<ModulesResponse> _fetchModulesFromServer({
    required int institutionId,
    required int accessTypeId,
    required String accessTypeName,
    required int personId,
    required int periodId,
    required String deviceSerial,
    int? studentPersonId,
    int? roleIndex,
    int? periodIndex,
    bool isFirstAccess = false,
  }) async {
    return await Get.find<ModulesProvider>().getModules(
      idinstitucion: institutionId,
      idtipoAcceso: accessTypeId,
      tipoAcceso: accessTypeName,
      idpersona: personId,
      idperiodo: periodId,
      idpersonaEstudiante: studentPersonId,
      idRol: _calculateRoleId(studentPersonId, roleIndex, periodIndex),
      serie: deviceSerial,
      accedioLogin: isFirstAccess ? 'si' : 'no',
    );
  }

  /// Calcula el ID del rol según el contexto del usuario
  static int? _calculateRoleId(
      int? studentPersonId, int? roleIndex, int? periodIndex) {
    // Si hay ID de estudiante, no se necesita rol (es un representante viendo a un estudiante)
    if (studentPersonId != null) return null;

    // Si es estudiante, no necesita rol específico
    if (GlobalMemory.to.isStudent) return null;

    // Para personal, obtener el rol del período y índice especificados
    if (roleIndex != null && periodIndex != null) {
      try {
        return GlobalMemory.to.periods[periodIndex].roles[roleIndex].idrol;
      } catch (e) {
        // Si hay error accediendo a los datos, retornar null
        return null;
      }
    }

    return null;
  }

  /// Configura el token y las notificaciones push
  static Future<void> _configureTokenAndNotifications(String token) async {
    try {
      await OneSignal.login(token);

      GlobalMemory.to.box.write("token", token);

      _logger.i('''Configurando token y notificaciones (${token.length}): 
      $token''');

    } catch (e) {
      _logger.e('Error configurando notificaciones: $e');
    }
  }

  /// Configura datos específicos según el tipo de usuario
  static Future<void> _configureUserSpecificData({
    required ModulesResponse response,
    int? studentPersonId,
    int? roleIndex,
    int? periodIndex,
    bool switchingToRepresentative = false,
  }) async {
    if (GlobalMemory.to.isStudent) {
      await _configureStudentData(response);
    } else if (!GlobalMemory.to.isPersonal) {
      await _configureRepresentativeData(response, studentPersonId);
    } else {
      await _configurePersonalData(roleIndex, periodIndex);
    }
  }

  /// Configura datos específicos para estudiantes
  static Future<void> _configureStudentData(ModulesResponse response) async {
    // Para estudiantes, generalmente no hay configuración adicional específica
    // La mayoría de datos ya vienen en la respuesta del servidor
  }

  /// Configura datos específicos para representantes
  static Future<void> _configureRepresentativeData(
    ModulesResponse response,
    int? studentPersonId,
  ) async {
    if (studentPersonId == null) return;

    try {
      // Guardar ID del estudiante representado
      GlobalMemory.to.saveIdRepresentative(idRepresentante: studentPersonId);

      // Actualizar lista de representados en memoria global
      if (response.representados != null) {
        GlobalMemory.to.accessType.representatives = List.from(response
            .representados!
            .map((e) => Representative.fromJson(e.toJson())));

        // Guardar instituciones actualizadas
        GlobalMemory.to.saveInstitutions(GlobalMemory.to.institutions!);
      }
    } catch (e) {
      print('Error configurando datos de representante: $e');
    }
  }

  /// Configura datos específicos para personal educativo
  static Future<void> _configurePersonalData(
      int? roleIndex, int? periodIndex) async {
    if (roleIndex == null || periodIndex == null) return;

    try {
      // Guardar rol y período seleccionados
      GlobalMemory.to.saveRolSelected(index: roleIndex);
      GlobalMemory.to.savePeriodSelected(periodIndex);
    } catch (e) {
      print('Error configurando datos de personal: $e');
    }
  }

  // ═══════════════════════════════════════════════════════════════════════════════
  // MÉTODOS DE UTILIDAD
  // ═══════════════════════════════════════════════════════════════════════════════

  /// Verifica si los parámetros mínimos están presentes
  static bool validateRequiredParameters({
    required int institutionId,
    required int accessTypeId,
    required String accessTypeName,
    required int personId,
    required int periodId,
    required String deviceSerial,
  }) {
    return institutionId > 0 &&
        accessTypeId > 0 &&
        accessTypeName.isNotEmpty &&
        personId > 0 &&
        periodId > 0 &&
        deviceSerial.isNotEmpty;
  }

  /// Obtiene el tipo de usuario actual como string
  static String getCurrentUserType() {
    if (GlobalMemory.to.isStudent) return "estudiante";
    if (GlobalMemory.to.isPersonal) return "personal";
    return "representante";
  }

  /// Verifica si el usuario actual necesita seleccionar un estudiante
  static bool needsStudentSelection() {
    return !GlobalMemory.to.isStudent &&
        !GlobalMemory.to.isPersonal &&
        (GlobalMemory.to.representatives?.isNotEmpty ?? false);
  }

  /// Obtiene la lista de estudiantes disponibles para un representante
  static List<Representative> getAvailableStudents() {
    if (GlobalMemory.to.isStudent || GlobalMemory.to.isPersonal) {
      return [];
    }
    return GlobalMemory.to.representatives ?? [];
  }

  /// Refresca los datos iniciales sin mostrar loading
  ///
  /// Útil para actualizaciones silenciosas en background
  static Future<ModulesResponse?> refreshDataSilently({
    int? studentPersonId,
    int? roleIndex,
    int? periodIndex,
  }) async {
    try {
      final institution = GlobalMemory.to.institution;

      return await fetchInitialData(
        institutionId: institution.idinstitucion,
        accessTypeId: GlobalMemory.to.accessType.idtipoAcceso,
        accessTypeName: GlobalMemory.to.accessType.tipoAcceso,
        personId: institution.idpersona,
        periodId: GlobalMemory.to.periodSelected.idperiodo,
        deviceSerial: GlobalMemory.to.userIdDevice ?? "",
        studentPersonId: studentPersonId,
        roleIndex: roleIndex,
        periodIndex: periodIndex,
        showLoading: false,
        isFirstAccess: false,
      );
    } catch (e) {
      print('Error refrescando datos silenciosamente: $e');
      return null;
    }
  }
}
