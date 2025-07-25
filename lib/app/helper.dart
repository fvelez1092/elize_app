// ═══════════════════════════════════════════════════════════════════════════════
// ARCHIVO HELPER LEGACY - MANTIENE COMPATIBILIDAD CON IMPORTACIONES EXISTENTES
// ═══════════════════════════════════════════════════════════════════════════════
//
// NOTA: Este archivo está deprecado. Los nuevos desarrollos deben usar:
// - import 'package:elize/app/helpers/helpers.dart';
// - import 'package:elize/app/helpers/authentication_helper.dart';
// - import 'package:elize/app/helpers/error_management_helper.dart';
// - import 'package:elize/app/helpers/api_constants.dart';
//
// Las siguientes exportaciones mantienen compatibilidad temporal con el código existente.

// Reexportaciones de los nuevos helpers
export 'package:elize/app/helpers/authentication_helper.dart';
export 'package:elize/app/helpers/error_management_helper.dart';
export 'package:elize/app/helpers/api_constants.dart';
export 'package:elize/app/helpers/format_helper.dart';
export 'package:elize/app/helpers/data_initialization_helper.dart';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/data/models/representative/login_response_model.dart';
import 'package:elize/app/data/providers/modules_provider.dart';
import 'package:elize/app/data/providers/representative/user_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
// import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:permission_handler/permission_handler.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:logger/logger.dart';
// ignore: depend_on_referenced_packages
// import 'package:path_provider/path_provider.dart';

Logger logger = Logger();

// ═══════════════════════════════════════════════════════════════════════════════
// CONFIGURACIÓN DE API Y URLS
// ═══════════════════════════════════════════════════════════════════════════════

/// URLs base para las APIs del sistema
///
/// Configuración de endpoints para diferentes ambientes:
/// - Test: Para desarrollo y pruebas
/// - Producción: Para el ambiente live
const String apiUrlTest = 'https://test.api.elize.com.ec';
// const String apiUrlTest = 'http://192.168.100.214:3100';
const String apiUrl = 'https://api.elize.com.ec';
// const String apiUrl = '192.168.68.107:3100';

/// URL base para archivos y recursos estáticos

// const String apiUrl = 'https://inappropriate-glucose-rw-systematic.trycloudflare.com';
// const String apiUrl = 'http://192.168.100.214:3100';
const String filesUrl = 'https://storage.googleapis.com/elize-app';

/// Configuración de timeouts y límites
const int timeout = 60; // Timeout en segundos para requests HTTP
int maxWeight = 30 * 1024 * 1024; // Peso máximo de archivos: 30MB

// ═══════════════════════════════════════════════════════════════════════════════
// ENDPOINTS - MÓDULO REPRESENTANTE
// ═══════════════════════════════════════════════════════════════════════════════

/// Endpoints relacionados con funcionalidades para representantes de estudiantes
const String userUrl = '/usuarios';
const String comunicationUrl = '/comunicaciones';
const String classRoomUrl = '/aula';
const String classRoomResumeUrl = '/aula/resumen-clase';
const String taskUrl = '/aula/mostrar-tareas';
const String activitieUrl = '/aula/mostrar-actividades';
const String refreshActivitieUrl = '/aula/actualizar-actividad';
const String activitiePendingUrl = '/aula/mostrar-actividades-pendientes';
const String resourseUrl = '/aula/mostrar-recursos';
const String partialUrl = '/calificaciones/ver-parciales';
const String noteUrl = '/calificaciones/ver-notas';
const String calendarUrl = '/calendario/ver-eventos';
const String collectingUrl = '/billetera';
const String justification = '/justificaciones';
const String institutionalRepositoryUrl = '/representante/repositorio';
const String schoolSuppliesUrl = '/comunicaciones/mis-utiles-escolares';
const String classSheduleUrl = '/horarios/resumen';
const String comunicationChatUrl = '/comunicaciones/respuestas';
const String comunicationReceptorsPersonalUrl = '/comunicaciones/personal';

// ═══════════════════════════════════════════════════════════════════════════════
// ENDPOINTS - MÓDULO ESTUDIANTE
// ═══════════════════════════════════════════════════════════════════════════════

/// Endpoints específicos para funcionalidades de estudiantes
const String studentUserUrl = '/usuarios/estudiante';
const String studentComunicationUrl = '/estudiante/comunicaciones';
const String studentClassRoomUrl = '/estudiante/aula';
const String studentClassRoomResumeUrl = '/estudiante/aula/resumen-clase';
const String studentTaskUrl = '/estudiante/aula/mostrar-tareas';
const String studentActivitieUrl = '/estudiante/aula/mostrar-actividades';
const String studentRefreshActivitieUrl =
    '/estudiante/aula/actualizar-actividad';
const String studentActivitiePendingUrl =
    '/estudiante/aula/mostrar-actividades-pendientes';
const String studentResourseUrl = '/estudiante/aula/mostrar-recursos';
const String studentPartialUrl = '/estudiante/calificaciones/ver-parciales';
const String studentNoteUrl = '/estudiante/calificaciones/ver-notas';
const String studentCalendarUrl = '/estudiante/calendario/ver-eventos';
const String studentInstitutionalRepositoryUrl = '/estudiante/repositorio';
const String studentSchoolSuppliesUrl =
    '/estudiante/comunicaciones/mis-utiles-escolares';
const String studentClassSheduleUrl = '/estudiante/horarios/resumen';

// ═══════════════════════════════════════════════════════════════════════════════
// ENDPOINTS - MÓDULO PERSONAL
// ═══════════════════════════════════════════════════════════════════════════════

/// Endpoints para funcionalidades del personal educativo (profesores, administrativos)
const String personalUserUrl = '/usuarios/personal';
const String homePersonalUrl = '/personal/principal';
const String partialCursePersonalUrl = '/personal/varios';
// const String activePartialPersonalUrl = '/personal/parcial-activo';

/// Endpoints para gestión del aula por parte del personal
const String subjectPersonalUrl = '/personal/aula/resumen';
const String activityPersonalUrl = '/personal/aula/actividades';
const String studentPickPersonalUrl = '/personal/aula/actividades/estudiantes';
const String qualificationsPersonalUrl = '/personal/aula/calificaciones';
const String resourcePersonalUrl = '/personal/aula/recursos';
const String initialAttendancePersonalUrl = '/personal/aula/asistencias';
const String dailyAttendancePersonalUrl = '/personal/aula/asistencias/diarias';

/// Endpoints para comunicación del personal
const String comunicationPersonalUrl = '/personal/comunicacion';
const String comunicationChatPersonalUrl = '/personal/comunicacion/respuestas';
const String comunicationRepresentanteUrl = '/comunicaciones';
const String comunicationChatRepresentanteUrl =
    '/personal/comunicacion/respuestas';

// ═══════════════════════════════════════════════════════════════════════════════
// UTILIDADES NUMÉRICAS Y DE FORMATO
// ═══════════════════════════════════════════════════════════════════════════════

/// Convierte un número a string, eliminando decimales innecesarios
///
/// Ejemplo:
/// - 5.0 → "5"
/// - 5.25 → "5.25"
String valorParseado(num number) {
  final intPart = number.toInt();
  final doublePart = number - intPart;
  if (doublePart == 0.0) {
    return intPart.toString();
  }
  return number.toStringAsFixed(2);
}

/// Convierte un string hexadecimal a entero
///
/// Acepta formatos con o sin prefijo "0x"
/// Ejemplo: "0xFF" o "FF" → 255
int hexaintFromString(String strCode) {
  // Remover prefijo 0x si existe
  if (strCode.startsWith('0x')) {
    strCode = strCode.substring(2);
  }
  return int.parse(strCode, radix: 16);
}

// ═══════════════════════════════════════════════════════════════════════════════
// GESTIÓN DE SESIÓN Y AUTENTICACIÓN
// ═══════════════════════════════════════════════════════════════════════════════

/// Cierra la sesión del usuario actual
///
/// Parámetros:
/// - [text]: Mensaje opcional a mostrar al usuario
/// - [showLoading]: Si debe mostrar un indicador de carga
///
/// Proceso:
/// 1. Marca el estado de logout en GlobalMemory
/// 2. Muestra loading si está habilitado
/// 3. Obtiene el token del almacenamiento local
/// 4. Llama al endpoint de logout en el servidor
/// 5. Limpia la memoria global y redirige al login
Future<void> logout({String? text, bool showLoading = true}) async {
  GlobalMemory.to.isLogout = true;

  if (showLoading) {
    await EasyLoading.show(
      dismissOnTap: false,
      status: 'Cargando...',
      maskType: EasyLoadingMaskType.black,
    );
  }

  var token = GlobalMemory.to.box.read("token");
  await 1.delay();

  if (token != null) {
    try {
      await Get.find<UserProvider>().logout(
          idpersona: GlobalMemory.to.institution.idpersona,
          token: token,
          idinstitucion: GlobalMemory.to.institution.idinstitucion,
          serie: GlobalMemory.to.userIdDevice ?? "");
      // ignore: empty_catches
    } catch (e) {}
  }

  if (showLoading) {
    await EasyLoading.dismiss();
  }

  await GlobalMemory.to.logout();

  if (text != null) {
    showSnackBar(text, type: TypeSnackBar.warning);
  }
  // await Get.offAllNamed(Routes.login);
}

// ═══════════════════════════════════════════════════════════════════════════════
// GESTIÓN DE ERRORES Y LOGGING
// ═══════════════════════════════════════════════════════════════════════════════

/// Envía información de errores al servidor para logging centralizado
///
/// Parámetros:
/// - [error]: Mensaje de error
/// - [stackTrace]: Stack trace del error
/// - [action]: Acción que causó el error
/// - [proceso]: Proceso donde ocurrió el error
/// - [token]: Token de autenticación
///
/// Esta función permite el monitoreo centralizado de errores en producción
Future<void> saveError({
  required String error,
  required String stackTrace,
  required String action,
  required String proceso,
  required String token,
}) async {
  try {
    var messageErrorAll = "$error\n$stackTrace";
    await Get.find<UserProvider>().saveError(
      messageError: messageErrorAll,
      action: action,
      proceso: proceso,
      token: token,
    );
  } catch (e) {
    if (kDebugMode) {
      print(e);
    }
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// INICIALIZACIÓN Y CARGA DE DATOS
// ═══════════════════════════════════════════════════════════════════════════════

/// Obtiene los datos iniciales del usuario y configura la sesión
///
/// Esta función centraliza la carga de módulos, configuración de tokens
/// y sincronización con OneSignal para notificaciones push.
///
/// Parámetros requeridos para la identificación del usuario:
/// - [idinstitucion]: ID de la institución educativa
/// - [idtipoAcceso]: Tipo de acceso (estudiante, representante, personal)
/// - [tipoAcceso]: Descripción del tipo de acceso
/// - [idpersona]: ID de la persona autenticada
/// - [idperiodo]: ID del período académico
/// - [serie]: Identificador del dispositivo
///
/// Parámetros opcionales:
/// - [idpersonaEstudiante]: ID del estudiante (para representantes)
/// - [indexRol]: Índice del rol seleccionado
/// - [indexPeriod]: Índice del período seleccionado
/// - [showLoading]: Mostrar indicador de carga
/// - [ifFirst]: Si es el primer acceso
/// - [changeToRepresentative]: Si se está cambiando a vista de representante
Future<ModulesResponse> fetchInitialData({
  required int idinstitucion,
  required int idtipoAcceso,
  required String tipoAcceso,
  required int idpersona,
  required int idperiodo,
  required int? idpersonaEstudiante,
  required String serie,
  int? indexRol,
  int? indexPeriod,
  bool showLoading = true,
  bool ifFirst = false,
  bool changeToRepresentative = false,
}) async {
  if (showLoading) {
    await EasyLoading.show(
      dismissOnTap: false,
      status: 'Cargando...',
      maskType: EasyLoadingMaskType.black,
    );
  }

  // Obtener módulos del servidor
  var respuesta = await Get.find<ModulesProvider>().getModules(
    idinstitucion: idinstitucion,
    idtipoAcceso: idtipoAcceso,
    tipoAcceso: tipoAcceso,
    idpersona: idpersona,
    idperiodo: idperiodo,
    idpersonaEstudiante: idpersonaEstudiante,
    idRol: idpersonaEstudiante != null
        ? null
        : GlobalMemory.to.isStudent
            ? null
            : GlobalMemory.to.periods[indexPeriod!].roles[indexRol!].idrol,
    serie: serie,
    accedioLogin: ifFirst ? 'si' : 'no',
  );

  // Configurar token y notificaciones si la respuesta es exitosa
  if (respuesta.ok) {
    logger.w('Configurando token y notificaciones: ${respuesta.token}');
    await OneSignal.login(respuesta.token);
    GlobalMemory.to.box.write("token", respuesta.token);
  }

  // Configuración específica según el tipo de usuario
  if (GlobalMemory.to.isStudent) {
    // Configuración para estudiantes
  } else if (!GlobalMemory.to.isPersonal) {
    // Configuración para representantes
    GlobalMemory.to.saveIdRepresentative(idRepresentante: idpersonaEstudiante!);
    GlobalMemory.to.accessType.representatives = List.from(respuesta
        .representados!
        .map((e) => Representative.fromJson(e.toJson())));
    GlobalMemory.to.saveInstitutions(GlobalMemory.to.institutions!);
  } else {
    // Configuración para personal educativo
    GlobalMemory.to.saveRolSelected(index: indexRol!);
    GlobalMemory.to.savePeriodSelected(indexPeriod!);
  }

  if (showLoading) {
    await EasyLoading.dismiss();
  }

  return respuesta;
}

// ═══════════════════════════════════════════════════════════════════════════════
// UTILIDADES DE TIEMPO Y FECHAS
// ═══════════════════════════════════════════════════════════════════════════════

/// Enumeración para diferentes unidades de tiempo
enum MyTime {
  months,
  weeks,
  days,
  hours,
  minuts,
  seconds,
}

/// Mapeo de unidades de tiempo a sus representaciones en español
const Map<MyTime, String> timeValues = {
  MyTime.months: 'meses',
  MyTime.weeks: 'semanas',
  MyTime.days: 'días',
  MyTime.hours: 'horas',
  MyTime.minuts: 'minutos',
  MyTime.seconds: 'segundos',
};

/// Calcula el tiempo restante o transcurrido entre dos fechas
///
/// Retorna un mapa con información sobre:
/// - [strTime]: Texto para tiempo restante/transcurrido
/// - [strTime2]: Texto alternativo para fecha específica
/// - [time]: Cantidad numérica de tiempo
/// - [type]: Unidad de tiempo (MyTime enum)
///
/// Maneja tanto fechas futuras (tiempo restante) como pasadas (tiempo transcurrido)
Map<String, dynamic> getTiempo(DateTime fechaEntrega, DateTime fechaActual) {
  final diferencia = fechaEntrega.difference(fechaActual);

  // Tiempo futuro (fecha de entrega aún no llega)
  if (diferencia.isNegative == false) {
    // Meses (720 horas = 30 días)
    if (diferencia.inHours >= 720) {
      return <String, dynamic>{
        "strTime": "finaliza en",
        "strTime2": "finaliza el",
        "time": (diferencia.inDays / 30).round(),
        "type": MyTime.months
      };
    }
    // Semanas (168 horas = 7 días)
    if (diferencia.inHours >= 168) {
      return <String, dynamic>{
        "strTime": "finaliza en",
        "strTime2": "finaliza el",
        "time": (diferencia.inDays / 7).round(),
        "type": MyTime.weeks
      };
    }
    // Días
    if (diferencia.inHours >= 24) {
      return <String, dynamic>{
        "strTime": "finaliza en",
        "strTime2": "finaliza el",
        "time": diferencia.inDays,
        "type": MyTime.days
      };
    }
    // Horas
    if (diferencia.inHours > 0) {
      return <String, dynamic>{
        "strTime": "finaliza en",
        "strTime2": "finaliza el",
        "time": diferencia.inHours,
        "type": MyTime.hours
      };
    }
    // Minutos
    if (diferencia.inMinutes > 0) {
      return <String, dynamic>{
        "strTime": "finaliza en",
        "strTime2": "finaliza el",
        "time": diferencia.inMinutes,
        "type": MyTime.minuts
      };
    }
    // Segundos
    if (diferencia.inSeconds > 0) {
      return <String, dynamic>{
        "strTime": "finaliza en",
        "strTime2": "finaliza el",
        "time": diferencia.inSeconds,
        "type": MyTime.seconds
      };
    }
  }

  // Tiempo pasado (fecha de entrega ya pasó)
  final diferenciaPasada = fechaActual.difference(fechaEntrega);

  // Meses
  if (diferenciaPasada.inHours > 720) {
    return <String, dynamic>{
      "strTime": "finalizó hace",
      "strTime2": "finalizó el",
      "time": (diferenciaPasada.inDays / 30).round(),
      "type": MyTime.months
    };
  }
  // Semanas
  if (diferenciaPasada.inHours > 168) {
    return <String, dynamic>{
      "strTime": "finalizó hace",
      "strTime2": "finalizó el",
      "time": (diferenciaPasada.inDays / 7).round(),
      "type": MyTime.weeks
    };
  }
  // Días
  if (diferenciaPasada.inHours > 24) {
    return <String, dynamic>{
      "strTime": "finalizó hace",
      "strTime2": "finalizó el",
      "time": diferenciaPasada.inDays,
      "type": MyTime.days
    };
  }
  // Horas
  if (diferenciaPasada.inHours > 0) {
    return <String, dynamic>{
      "strTime": "finalizó hace",
      "strTime2": "finalizó el",
      "time": diferenciaPasada.inHours,
      "type": MyTime.hours
    };
  }
  // Minutos
  if (diferenciaPasada.inMinutes > 0) {
    return <String, dynamic>{
      "strTime": "finalizó hace",
      "strTime2": "finalizó el",
      "time": diferenciaPasada.inMinutes,
      "type": MyTime.minuts
    };
  }
  // Segundos o tiempo exacto
  return <String, dynamic>{
    "strTime": "finalizó hace",
    "strTime2": "finalizó el",
    "time": diferenciaPasada.inSeconds > 0 ? diferenciaPasada.inSeconds : 0,
    "type": MyTime.seconds
  };
}

/// Compara si dos fechas corresponden al mismo día
///
/// Ignora la hora y compara solo año, mes y día
bool isSameDay(DateTime? date1, DateTime date2) {
  if (date1 == null) {
    return false;
  }
  return date1.year == date2.year &&
      date1.month == date2.month &&
      date1.day == date2.day;
}

/// Formatea una fecha en español con formato largo
///
/// Ejemplo: "Lunes 15 de enero del 2024, 14:30:00"
///
/// Parámetros:
/// - [date]: Fecha a formatear
/// - [initialText]: Texto inicial opcional
/// - [showTime]: Si incluir la hora
String formatDate({
  required DateTime date,
  String initialText = "",
  bool showTime = true,
}) {
  var parsedCapitaliseDayOfWeekend = initialText.isNotEmpty
      ? " ${mapDays[date.weekday]!.toLowerCase()}"
      : mapDays[date.weekday]!;
  var timeParseado = showTime ? ", ${DateFormat("HH:mm:ss").format(date)}" : "";
  var dateParseada =
      "$initialText$parsedCapitaliseDayOfWeekend ${date.day} de ${mapMonths[date.month]} del ${date.year}$timeParseado";
  return dateParseada;
}

/// Formatea una fecha en español con formato corto
///
/// Ejemplo: "Lun. 15 Ene. 2024 14:30"
///
/// Parámetros:
/// - [date]: Fecha a formatear
/// - [initialText]: Texto inicial opcional
/// - [showTime]: Si incluir la hora
String formatDateShort({
  required DateTime date,
  String initialText = "",
  bool showTime = true,
}) {
  var parsedCapitaliseDayOfWeekend = initialText.isNotEmpty
      ? " ${mapDays[date.weekday]!.toLowerCase()}"
      : mapDays[date.weekday]!;
  var timeParseado = showTime ? " ${DateFormat("HH:mm").format(date)}" : "";
  var dateParseada =
      "$initialText${parsedCapitaliseDayOfWeekend.substring(0, 3)}. ${date.day} ${mapMonths[date.month]!.substring(0, 3)}. ${date.year}$timeParseado";
  return dateParseada;
}

// ═══════════════════════════════════════════════════════════════════════════════
// FUNCIONES COMENTADAS - DESCARGA DE ARCHIVOS
// ═══════════════════════════════════════════════════════════════════════════════

/// Función comentada para descarga de archivos
/// 
/// Esta funcionalidad está deshabilitada pero se mantiene para referencia futura.
/// Requeriría permisos de almacenamiento y el paquete flutter_downloader.
/// 
// Future<void> downloadFile(String urlDown, String name) async {
//   final status = await Permission.storage.request();
//   
//   if (status.isDenied) {
//     showSnackBar("No se puede descargar el archivo",
//         type: TypeSnackBar.warning);
//     return;
//   }
//   
//   showSnackBar("Descargando archivo", type: TypeSnackBar.info);
//   
//   final externalDir = await getExternalStorageDirectory();
//   await FlutterDownloader.enqueue(
//     url: '$filesUrl/$urlDown',
//     savedDir: externalDir!.path,
//     fileName: name,
//     showNotification: true,
//     openFileFromNotification: true,
//     timeout: 4000,
//     allowCellular: true,
//   );
// }
