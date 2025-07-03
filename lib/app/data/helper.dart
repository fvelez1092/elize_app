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
// ignore: depend_on_referenced_packages
// import 'package:path_provider/path_provider.dart';

const String apiUrlTest = 'https://test.api.elize.com.ec';
// const String apiUrlTest = 'http://192.168.100.214:3100';
const String apiUrl = 'https://api.elize.com.ec';
// const String apiUrl = 'http://192.168.100.214:3100';
const String filesUrl = 'https://storage.googleapis.com/elize-app';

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

// estudiante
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

// personal
const String personalUserUrl = '/usuarios/personal';
const String homePersonalUrl = '/personal/principal';
const String partialCursePersonalUrl = '/personal/varios';
// const String activePartialPersonalUrl = '/personal/parcial-activo';

const String subjectPersonalUrl = '/personal/aula/resumen';
const String activityPersonalUrl = '/personal/aula/actividades';
const String studentPickPersonalUrl = '/personal/aula/actividades/estudiantes';

const String qualificationsPersonalUrl = '/personal/aula/calificaciones';

const String resourcePersonalUrl = '/personal/aula/recursos';

const String initialAttendancePersonalUrl = '/personal/aula/asistencias';
const String dailyAttendancePersonalUrl = '/personal/aula/asistencias/diarias';

const String comunicationPersonalUrl = '/personal/comunicacion';
const String comunicationChatPersonalUrl = '/personal/comunicacion/respuestas';

const String comunicationRepresentanteUrl = '/comunicaciones';
const String comunicationChatRepresentanteUrl =
    '/personal/comunicacion/respuestas';

const int timeout = 60;

int maxWeight = 30 * 1024 * 1024;

String valorParseado(num number) {
  // split the number into two parts
  final intPart = number.toInt();
  final doublePart = number - intPart;
  if (doublePart == 0.0) {
    return intPart.toString();
  }
  return number.toStringAsFixed(2);
}

int hexaintFromString(String strCode) {
  // if has 0x remove it
  if (strCode.startsWith('0x')) {
    strCode = strCode.substring(2);
  }

  return int.parse(strCode, radix: 16);
}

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

// mandar error a un endpoind para que se guarde
Future<void> saveError(
    {required String error,
    required String stackTrace,
    required String action,
    required String proceso,
    required String token}) async {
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

Future<ModulesResponse> fetchInitialData({
  required int idinstitucion,
  required int idtipoAcceso,
  required String tipoAcceso,
  required int idpersona,
  required int idperiodo,
  required int? idpersonaEstudiante,
  int? indexRol,
  int? indexPeriod,
  // required String plataforma,
  required String serie,
  bool showLoading = true,
  bool ifFirst = false,
  bool changeToRepresentative = false,
}) async {
  // isLoading = true;

  if (showLoading) {
    await EasyLoading.show(
      dismissOnTap: false,
      status: 'Cargando...',
      maskType: EasyLoadingMaskType.black,
    );
  }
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
    // plataforma: "MÓVIL",
    serie: serie,
    accedioLogin: ifFirst ? 'si' : 'no',
  );
  if (respuesta.ok) {
    await OneSignal.login(respuesta.token);
    GlobalMemory.to.box.write("token", respuesta.token);
  }

  if (GlobalMemory.to.isStudent) {
    // GlobalMemory.to.saveIdRepresentative(idRepresentante: respuesta.representados![0].idpersonaEstudiante);
  } else if (!GlobalMemory.to.isPersonal) {
    GlobalMemory.to.saveIdRepresentative(idRepresentante: idpersonaEstudiante!);
    // vamos a actualizard los representatives del globalmemory y de local storage
    GlobalMemory.to.accessType.representatives = List.from(respuesta
        .representados!
        .map((e) => Representative.fromJson(e.toJson())));
    GlobalMemory.to.saveInstitutions(GlobalMemory.to.institutions!);
  } else {
    // if (changeToRepresentative) {
    GlobalMemory.to.saveRolSelected(index: indexRol!);
    GlobalMemory.to.savePeriodSelected(indexPeriod!);
    // }
  }
  if (showLoading) {
    await EasyLoading.dismiss();
  }

  return respuesta;

  // update();
}

// Future<void> downloadFile(String urlDown, String name) async {
//   final status = await Permission.storage.request();
//   // loading
//   if (status.isDenied) {
//     showSnackBar("No se puede descargar el archivo",
//         type: TypeSnackBar.warning);
//     return;
//   }
//   showSnackBar("Descargando archivo", type: TypeSnackBar.info);

//   // if (status.isGranted) {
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

enum MyTime {
  months,
  weeks,
  days,
  hours,
  minuts,
  seconds,
}

const Map<MyTime, String> timeValues = {
  MyTime.months: 'meses',
  MyTime.weeks: 'semanas',
  MyTime.days: 'días',
  MyTime.hours: 'horas',
  MyTime.minuts: 'minutos',
  MyTime.seconds: 'segundos',
};

Map<String, dynamic> getTiempo(DateTime fechaEntrega, DateTime fechaActual) {
  // en meses
  if (fechaEntrega.difference(fechaActual).inHours >= 720) {
    return <String, dynamic>{
      "strTime": "finaliza en",
      "strTime2": "finaliza el",
      "time": (fechaEntrega.difference(fechaActual).inDays / 30).round(),
      "type": MyTime.months
    };
  }
  // en semanas
  if (fechaEntrega.difference(fechaActual).inDays >= 168) {
    return <String, dynamic>{
      "strTime": "finaliza en",
      "strTime2": "finaliza el",
      "time": (fechaEntrega.difference(fechaActual).inDays / 7).round(),
      "type": MyTime.weeks
    };
  }
  if (fechaEntrega.difference(fechaActual).inHours >= 24) {
    return <String, dynamic>{
      "strTime": "finaliza en",
      "strTime2": "finaliza el",
      "time": fechaEntrega.difference(fechaActual).inDays,
      "type": MyTime.days
    };
  } else if (fechaEntrega.difference(fechaActual).inHours > 0) {
    return <String, dynamic>{
      "strTime": "finaliza en",
      "strTime2": "finaliza el",
      "time": fechaEntrega.difference(fechaActual).inHours,
      "type": MyTime.hours
    };
  } else if (fechaEntrega.difference(fechaActual).inMinutes > 0) {
    return <String, dynamic>{
      "strTime": "finaliza en",
      "strTime2": "finaliza el",
      "time": fechaEntrega.difference(fechaActual).inMinutes,
      "type": MyTime.minuts
    };
  } else if (fechaEntrega.difference(fechaActual).inSeconds > 0) {
    return <String, dynamic>{
      "strTime": "finaliza en",
      "strTime2": "finaliza el",
      "time": fechaEntrega.difference(fechaActual).inSeconds,
      "type": MyTime.seconds
    };
  } else {
    // meses
    if (fechaActual.difference(fechaEntrega).inHours > 720) {
      return <String, dynamic>{
        "strTime": "finalizó hace",
        "strTime2": "finalizó el",
        "time": (fechaActual.difference(fechaEntrega).inDays / 30).round(),
        "type": MyTime.months
      };
    }
    if (fechaActual.difference(fechaEntrega).inHours > 168) {
      return <String, dynamic>{
        "strTime": "finalizó hace",
        "strTime2": "finalizó el",
        // semanas redondeada a este numero
        "time": (fechaActual.difference(fechaEntrega).inDays / 7).round(),
        "type": MyTime.weeks
      };
    } else if (fechaActual.difference(fechaEntrega).inHours > 24) {
      return <String, dynamic>{
        "strTime": "finalizó hace",
        "strTime2": "finalizó el",
        "time": fechaActual.difference(fechaEntrega).inDays,
        "type": MyTime.days
      };
    } else if (fechaActual.difference(fechaEntrega).inHours > 0) {
      return <String, dynamic>{
        "strTime": "finalizó hace",
        "strTime2": "finalizó el",
        "time": fechaActual.difference(fechaEntrega).inHours,
        "type": MyTime.hours
      };
    } else if (fechaActual.difference(fechaEntrega).inMinutes > 0) {
      return <String, dynamic>{
        "strTime": "finalizó hace",
        "strTime2": "finalizó el",
        "time": fechaActual.difference(fechaEntrega).inMinutes,
        "type": MyTime.minuts
      };
    } else if (fechaActual.difference(fechaEntrega).inSeconds > 0) {
      return <String, dynamic>{
        "strTime": "finalizó hace",
        "strTime2": "finalizó el",
        "time": fechaActual.difference(fechaEntrega).inSeconds,
        "type": MyTime.seconds
      };
    } else {
      return <String, dynamic>{
        "strTime": "finalizó hace",
        "strTime2": "finalizó el",
        "time": 0,
        "type": MyTime.seconds
      };
    }
  }
}

bool isSameDay(DateTime? date1, DateTime date2) {
  if (date1 == null) {
    return false;
  }
  return date1.year == date2.year &&
      date1.month == date2.month &&
      date1.day == date2.day;
}

String formatDate(
    {required DateTime date, String initialText = "", bool showTime = true}) {
  var parsedCapitaliseDayOfWeekend = initialText.isNotEmpty
      ? " ${mapDays[date.weekday]!.toLowerCase()}"
      : mapDays[date.weekday]!;
  var timeParseado = showTime ? ", ${DateFormat("HH:mm:ss").format(date)}" : "";
  var dateParseada =
      "$initialText$parsedCapitaliseDayOfWeekend ${date.day} de ${mapMonths[date.month]} del ${date.year}$timeParseado";
  return dateParseada;
}

String formatDateShort(
    {required DateTime date, String initialText = "", bool showTime = true}) {
  var parsedCapitaliseDayOfWeekend = initialText.isNotEmpty
      ? " ${mapDays[date.weekday]!.toLowerCase()}"
      : mapDays[date.weekday]!;
  var timeParseado = showTime ? " ${DateFormat("HH:mm").format(date)}" : "";
  var dateParseada =
      "$initialText${parsedCapitaliseDayOfWeekend.substring(0, 3)}. ${date.day} ${mapMonths[date.month]!.substring(0, 3)}. ${date.year}$timeParseado";
  return dateParseada;
}
