import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/data/providers/modules_provider.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

const String apiUrl = 'https://test.api.elize.com.ec';
// const String apiUrl = 'http://192.168.0.103:3001';
const String filesUrl = 'https://storage.googleapis.com/elize-app';

const String userUrl = '/usuarios';
const String comunicationUrl = '/comunicaciones';
const String classRoomUrl = '/aula-virtual';
const String activitieUrl = '/aula-virtual/mostrar-actividades';
const String refreshActivitieUrl = '/aula-virtual/actualizar-actividad';
const String activitiePendingUrl =
    '/aula-virtual/mostrar-actividades-pendientes';
const String resourseUrl = '/aula-virtual/mostrar-recursos';
const String partialUrl = '/calificaciones/ver-parciales';
const String noteUrl = '/calificaciones/ver-notas';
const String calendarUrl = '/calendario/ver-eventos';
const String collectingUrl = '/colecturia/mostrar-productos';

const int timeout = 30;

Future<ModulesResponse> fetchInitialData({
  required int idinstitucion,
  required int idtipoAcceso,
  required String tipoAcceso,
  required int idpersona,
  required int idperiodo,
  required int idpersonaEstudiante,
  required String plataforma,
  required String serie,
  bool showLoading = true,
}) async {
  // isLoading = true;
  if (showLoading) {
    await EasyLoading.show(
      dismissOnTap: false,
      status: 'Cargando ...',
      maskType: EasyLoadingMaskType.black,
    );
  }

  GlobalMemory.to.saveIdRepresentative(idRepresentante: idpersonaEstudiante);
  var respuesta = await Get.find<ModulesProvider>().getModules(
    idinstitucion: idinstitucion,
    idtipoAcceso: idtipoAcceso,
    tipoAcceso: tipoAcceso,
    idpersona: idpersona,
    idperiodo: idperiodo,
    idpersonaEstudiante: idpersonaEstudiante,
    plataforma: plataforma,
    serie: serie,
  );
  if (showLoading) {
    await EasyLoading.dismiss();
  }
  GlobalMemory.to.saveModulesFromRepresentative(
      modules: respuesta, id: idpersonaEstudiante);
  return respuesta;
  // update();
}

// void gotoNotification({
//   required NotificationResponseModel dataNotification,
// }) {
//   switch (dataNotification.tab) {
//     case Tab.COMUNICACION:
//       Get.toNamed(Routes.comunicationDetail,
//           arguments: Comunication(
//             id: dataNotification.datos.id,
//             asunto: dataNotification.datos.asunto,
//             tipoComunicacion: dataNotification.datos.tipoComunicacion,
//             comunicado: dataNotification.datos.comunicado,
//             fechaComunicacion: dataNotification.datos.fechaComunicacion,
//             comunicado2: null,
//             prioridadComunicacion: dataNotification.datos.prioridadComunicacion,
//             visto: true,
//           ));
//       break;

//     default:
//   }
// }
enum time {
  months,
  weeks,
  days,
  hours,
  minuts,
  seconds,
}

const Map<time, String> timeValues = {
  time.months: 'meses',
  time.weeks: 'semanas',
  time.days: 'días',
  time.hours: 'horas',
  time.minuts: 'minutos',
  time.seconds: 'segundos',
};

Map<String, dynamic> getTiempo(DateTime fechaEntrega, DateTime fechaActual) {
  // en meses
  if (fechaEntrega.difference(fechaActual).inDays > 30) {
    return <String, dynamic>{
      "strTime": "finaliza en",
      "time": (fechaEntrega.difference(fechaActual).inDays / 30).round(),
      "type": time.months
    };
  }
  // en semanas
  if (fechaEntrega.difference(fechaActual).inDays >= 7) {
    return <String, dynamic>{
      "strTime": "finaliza en",
      "time": (fechaEntrega.difference(fechaActual).inDays / 7).round(),
      "type": time.weeks
    };
  }
  if (fechaEntrega.difference(fechaActual).inDays > 0) {
    return <String, dynamic>{
      "strTime": "finaliza en",
      "time": fechaEntrega.difference(fechaActual).inDays,
      "type": time.days
    };
  } else if (fechaEntrega.difference(fechaActual).inHours > 0) {
    return <String, dynamic>{
      "strTime": "finaliza en",
      "time": fechaEntrega.difference(fechaActual).inHours,
      "type": time.hours
    };
  } else if (fechaEntrega.difference(fechaActual).inMinutes > 0) {
    return <String, dynamic>{
      "strTime": "finaliza en",
      "time": fechaEntrega.difference(fechaActual).inMinutes,
      "type": time.minuts
    };
  } else if (fechaEntrega.difference(fechaActual).inSeconds > 0) {
    return <String, dynamic>{
      "strTime": "finaliza en",
      "time": fechaEntrega.difference(fechaActual).inSeconds,
      "type": time.seconds
    };
  } else {
    // meses
    if (fechaActual.difference(fechaEntrega).inDays > 30) {
      return <String, dynamic>{
        "strTime": "finalizó hace",
        "time": (fechaActual.difference(fechaEntrega).inDays / 30).round(),
        "type": time.months
      };
    }
    if (fechaActual.difference(fechaEntrega).inDays >= 7) {
      return <String, dynamic>{
        "strTime": "finalizó hace",
        // semanas redondeada a este numero
        "time": (fechaActual.difference(fechaEntrega).inDays / 7).round(),
        "type": time.weeks
      };
    } else if (fechaActual.difference(fechaEntrega).inDays > 0) {
      return <String, dynamic>{
        "strTime": "finalizó hace",
        "time": fechaActual.difference(fechaEntrega).inDays,
        "type": time.days
      };
    } else if (fechaActual.difference(fechaEntrega).inHours > 0) {
      return <String, dynamic>{
        "strTime": "finalizó hace",
        "time": fechaActual.difference(fechaEntrega).inHours,
        "type": time.hours
      };
    } else if (fechaActual.difference(fechaEntrega).inMinutes > 0) {
      return <String, dynamic>{
        "strTime": "finalizó hace",
        "time": fechaActual.difference(fechaEntrega).inMinutes,
        "type": time.minuts
      };
    } else if (fechaActual.difference(fechaEntrega).inSeconds > 0) {
      return <String, dynamic>{
        "strTime": "finalizó hace",
        "time": fechaActual.difference(fechaEntrega).inSeconds,
        "type": time.seconds
      };
    } else {
      return <String, dynamic>{
        "strTime": "finalizó hace",
        "time": 0,
        "type": time.seconds
      };
    }
  }
}
