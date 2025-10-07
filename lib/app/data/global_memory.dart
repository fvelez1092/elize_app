import 'dart:async';

import 'package:elize/app/data/models/global/modules_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/login_response_model.dart';
import 'package:elize/app/data/models/global/notification_response_model.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

// import 'package:elize/app/modules/personal/personal-comunication/controllers/personal_comunication_controller.dart';
// import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';

/// Clase singleton para manejar la memoria global de la aplicación Elize
///
/// Esta clase gestiona el estado global, preferencias del usuario,
/// configuración de la aplicación y persistencia de datos usando GetStorage.
///
/// Responsabilidades:
/// - Gestión de sesiones de usuario
/// - Configuración de instituciones y tipos de acceso
/// - Manejo de períodos académicos y roles
/// - Persistencia de datos del usuario
/// - Control de navegación y logout
class GlobalMemory {
  // ════════════════════════════════════════════════════════════════════════
  // SINGLETON Y STORAGE
  // ════════════════════════════════════════════════════════════════════════

  /// Instancia de GetStorage para persistencia local
  GetStorage box = GetStorage();
  
  /// Instancia de GetStorage para tarjetas tokenizadas (módulo pasarela)
  GetStorage boxTarjetas = GetStorage("tarjetas");

  /// Singleton pattern - Acceso global a la instancia
  static GlobalMemory get to => Get.find();

  // ════════════════════════════════════════════════════════════════════════
  // CONFIGURACIÓN DE LA APLICACIÓN
  // ════════════════════════════════════════════════════════════════════════

  /// URL base de la API
  String apiUrl = "";

  /// Padding general de la aplicación para diferentes tamaños de pantalla
  late EdgeInsets padding;

  /// ID único del dispositivo para notificaciones push
  String? userIdDevice;

  // ════════════════════════════════════════════════════════════════════════
  // CONTROL DE SESIÓN Y LOGOUT
  // ════════════════════════════════════════════════════════════════════════

  /// Flag para prevenir múltiples logout simultáneos
  /// Evita que se ejecuten varios logout al mismo tiempo
  bool isLogout = false;

  /// Datos de notificaciones push recibidas
  NotificationResponseModel? dataNotification;

  // ════════════════════════════════════════════════════════════════════════
  // INSTITUCIONES Y CONFIGURACIÓN INICIAL
  // ════════════════════════════════════════════════════════════════════════

  /// Lista de instituciones disponibles para el usuario
  List<Institution>? institutions;

  /// Índice de la institución seleccionada
  late int institutionSelected;

  /// Índice del tipo de acceso seleccionado (Personal, Estudiante, etc.)
  late int tipoAccesoSelected;

  /// Institución actualmente seleccionada
  Institution get institution => institutions![institutionSelected];

  /// Tipo de acceso actual basado en la institución seleccionada
  TiposAcceso get accessType => institution.tiposAccesos[tipoAccesoSelected];

  // ════════════════════════════════════════════════════════════════════════
  // TIPOS DE USUARIO
  // ════════════════════════════════════════════════════════════════════════

  /// Indica si el usuario actual es personal docente/administrativo
  late bool isPersonal;

  /// Indica si el usuario actual es estudiante
  late bool isStudent;

  // ════════════════════════════════════════════════════════════════════════
  // MÓDULO PERSONAL DOCENTE/ADMINISTRATIVO
  // ════════════════════════════════════════════════════════════════════════

  /// Lista de períodos académicos disponibles para personal
  List<Period> get periods => accessType.datosPersonal!;

  /// Período académico seleccionado por el personal
  Period get periodSelected => periods[periodSelectedIndex];

  /// Índice del período seleccionado para personal
  late int periodSelectedIndex;

  /// Rol actual del usuario dentro del período seleccionado
  Rol get rol => periodSelected.roles[rolSelectedIndex];

  /// Índice del rol seleccionado
  late int rolSelectedIndex;

  /// Comunicación seleccionada del personal
  // late PersonalComunication comunicacionPersonalSeleccionada;

  // ════════════════════════════════════════════════════════════════════════
  // MÓDULO ESTUDIANTE
  // ════════════════════════════════════════════════════════════════════════

  /// Lista de períodos académicos disponibles para estudiantes
  List<Period>? get periodsStudent => accessType.periodosEstudiante;

  /// Período académico seleccionado por el estudiante
  Period get periodStudentSelected =>
      periodsStudent![periodStudentSelectedIndex];

  /// Índice del período seleccionado para estudiante
  late int periodStudentSelectedIndex;

  // ════════════════════════════════════════════════════════════════════════
  // MÓDULO REPRESENTANTE
  // ════════════════════════════════════════════════════════════════════════

  /// Lista de representados (estudiantes) asociados al representante
  List<Representative>? get representatives => accessType.representatives;

  /// Comunicación seleccionada del representante
  late Comunication comunicacionRepresentanteSeleccionada;

  // ════════════════════════════════════════════════════════════════════════
  // MÉTODOS DE GESTIÓN DE SESIÓN
  // ════════════════════════════════════════════════════════════════════════

  /// Limpia toda la memoria global y resetea valores por defecto
  /// Se ejecuta durante logout o limpieza de sesión
  void cleanMemory() {
    isPersonal = false;
    isStudent = false;
    institutions = null;
    institutionSelected = 0;
    tipoAccesoSelected = 0;
    periodSelectedIndex = 0;
    rolSelectedIndex = 0;
  }

  /// Cierra sesión del usuario y limpia todos los datos
  ///
  /// Pasos:
  /// 1. Borra storage local
  /// 2. Logout de OneSignal (notificaciones)
  /// 3. Resetea flag de logout
  /// 4. Limpia memoria
  /// 5. Navega a login
  Future<void> logout() async {
    await box.erase();
    await OneSignal.logout();
    GlobalMemory.to.isLogout = false;
    cleanMemory();
    Get.offAllNamed(Routes.login);
  }

  // ════════════════════════════════════════════════════════════════════════
  // GESTIÓN DE INSTITUCIONES
  // ════════════════════════════════════════════════════════════════════════

  /// Guarda la lista de instituciones en storage local y memoria
  ///
  /// [instituciones] Lista de instituciones obtenida del backend
  Future<void> saveInstitutions(List<Institution> instituciones) async {
    institutions = instituciones;
    await box.write("instituciones", institutionsToJson(instituciones));
  }

  /// Verifica si existen instituciones guardadas y las carga en memoria
  ///
  /// Returns: true si hay instituciones guardadas, false en caso contrario
  bool haveInstitutions() {
    if (box.hasData("instituciones")) {
      institutions =
          LoginResponse.institutionsFromJson(box.read("instituciones"));
      return true;
    }
    return false;
  }

  /// Actualiza el estado de recuperación de contraseña en las instituciones
  /// Se ejecuta cuando se cambia el estado de recuperación
  void updateRestablecer() async {
    await box.write("instituciones", institutionsToJson(institutions!));
  }

  /// Guarda el índice de la institución seleccionada
  ///
  /// [index] Índice de la institución en la lista
  Future<void> saveInstitutionSelected(int index) async {
    institutionSelected = index;
    await box.write("institutionSelected", index);
  }

  /// Recupera el índice de la institución seleccionada desde storage
  ///
  /// Returns: Índice de la institución o null si no existe
  int? haveInstitutionSelected() {
    if (box.hasData("institutionSelected")) {
      institutionSelected = box.read("institutionSelected");
      return institutionSelected;
    }
    return null;
  }

  // ════════════════════════════════════════════════════════════════════════
  // GESTIÓN DE TIPOS DE ACCESO
  // ════════════════════════════════════════════════════════════════════════

  /// Guarda el tipo de acceso seleccionado y determina el tipo de usuario
  ///
  /// [index] Índice del tipo de acceso en la lista
  ///
  /// Automáticamente determina si es Personal o Estudiante basado en
  /// la disponibilidad de datosPersonal y periodosEstudiante
  Future<void> saveAccessTypeSelected(int index) async {
    tipoAccesoSelected = index;
    isPersonal = accessType.datosPersonal != null;
    isStudent = accessType.periodosEstudiante != null;
    await box.write("tipoAccesoSelected", index);
  }

  /// Recupera el tipo de acceso seleccionado desde storage
  ///
  /// Returns: Índice del tipo de acceso o null si no existe
  int? haveAccessTypeSelected() {
    if (box.hasData("tipoAccesoSelected")) {
      tipoAccesoSelected = box.read("tipoAccesoSelected");
      isPersonal = accessType.datosPersonal != null;
      isStudent = accessType.periodosEstudiante != null;
      return tipoAccesoSelected;
    }
    return null;
  }

  // ════════════════════════════════════════════════════════════════════════
  // GESTIÓN DE PERÍODOS ACADÉMICOS (PERSONAL)
  // ════════════════════════════════════════════════════════════════════════

  /// Guarda el período seleccionado para usuarios del personal
  ///
  /// [index] Índice del período en la lista de períodos disponibles
  Future<void> savePeriodSelected(int index) async {
    periodSelectedIndex = index;
    await box.write("periodSelected", index);
  }

  /// Recupera el período seleccionado para personal desde storage
  ///
  /// Returns: Índice del período o null si no existe
  int? havePeriodSelected() {
    if (box.hasData("periodSelected")) {
      periodSelectedIndex = box.read("periodSelected");
      return periodSelectedIndex;
    }
    return null;
  }

  // ════════════════════════════════════════════════════════════════════════
  // GESTIÓN DE PERÍODOS ACADÉMICOS (ESTUDIANTE)
  // ════════════════════════════════════════════════════════════════════════

  /// Guarda el período seleccionado para estudiantes
  ///
  /// [index] Índice del período en la lista de períodos de estudiante
  Future<void> savePeriodStudentSelected(int index) async {
    periodStudentSelectedIndex = index;
    await box.write("periodStudentSelected", index);
  }

  /// Recupera el período seleccionado para estudiante desde storage
  ///
  /// Returns: Índice del período o null si no existe
  int? havePeriodStudentSelected() {
    if (box.hasData("periodStudentSelected")) {
      periodStudentSelectedIndex = box.read("periodStudentSelected");
      return periodStudentSelectedIndex;
    }
    return null;
  }

  // ════════════════════════════════════════════════════════════════════════
  // GESTIÓN DE ROLES (PERSONAL)
  // ════════════════════════════════════════════════════════════════════════

  /// Guarda el rol seleccionado para usuarios del personal
  ///
  /// [index] Índice del rol dentro del período seleccionado
  Future<void> saveRolSelected({required int index}) async {
    rolSelectedIndex = index;
    await box.write("rolSelected", index);
  }

  /// Recupera el rol seleccionado desde storage
  ///
  /// Returns: Índice del rol o null si no existe
  int? haveRol() {
    if (box.hasData("rolSelected")) {
      rolSelectedIndex = box.read("rolSelected");
      return rolSelectedIndex;
    }
    return null;
  }

  /// Elimina el rol seleccionado y datos relacionados del storage
  ///
  /// Se ejecuta cuando se cambia de institución o se resetea la selección
  /// También limpia datos de cursos parciales y períodos
  void removeRolSelected() {
    box.remove("rolSelected");
    box.remove('partialCurse');
    box.remove('periodSelected');
  }

  // ════════════════════════════════════════════════════════════════════════
  // GESTIÓN DE REPRESENTANTES
  // ════════════════════════════════════════════════════════════════════════

  /// Guarda el ID del representante seleccionado (no el índice)
  ///
  /// [idRepresentante] ID único del representante/estudiante
  ///
  /// Nota: Se guarda el ID y no el índice para mayor robustez
  /// ante cambios en las listas
  Future<void> saveIdRepresentative({required int idRepresentante}) async {
    await box.write("idRepresentante", idRepresentante);
  }

  /// Recupera el ID del representante seleccionado desde storage
  ///
  /// Returns: ID del representante o null si no existe
  int? haveIdRepresentative() {
    if (box.hasData("idRepresentante")) {
      return box.read("idRepresentante");
    }
    return null;
  }

  /// Actualiza la lista de representados para un representante
  ///
  /// [representatives] Lista actualizada de representados
  ///
  /// TODO: Implementar funcionalidad completa
  Future<void> updateRepresentatives(List<Representado> representatives) async {
    // Implementación pendiente
  }

  // ════════════════════════════════════════════════════════════════════════
  // MÉTODOS DE MÓDULOS (COMENTADOS - PARA REFERENCIA FUTURA)
  // ════════════════════════════════════════════════════════════════════════

  // /// Guarda los módulos disponibles para un representante específico
  // Future<void> saveModulesFromRepresentative({
  //   required ModulesResponse modules,
  //   required int id
  // }) async {
  //   await box.write("modules_$id", modules.toJson());
  // }

  // /// Recupera los módulos de un representante específico
  // ModulesResponse haveModulesFromRepresentative({
  //   required int idPersonaEstudiante
  // }) {
  //   return ModulesResponse.fromJson(box.read("modules_$idPersonaEstudiante"));
  // }
}
