import 'dart:convert';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_respuestas_response_model.dart';
// import 'package:elize/app/data/models/representative/comunication_response_model.dart';
import 'package:elize/app/data/models/representative/notification_response_model.dart';
import 'package:elize/app/modules/comunication-chat/controllers/comunication_chat_controller.dart';
import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/personal-comunication-chat/controllers/personal_comunication_chat_controller.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/representative/home/controllers/home_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:encrypt/encrypt.dart' as aes;
import 'package:flutter/foundation.dart' show kReleaseMode, kDebugMode;
// importar solo el AnimationController
import 'package:get/get.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

Future<void> inicializeOneSignal(String apiKey) async {
  //Remove this method to stop OneSignal Debugging
  if (!kReleaseMode) {
    OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
  }

  OneSignal.Notifications.addClickListener((event) async {
    try {
      GlobalMemory.to.haveInstitutions();
      int? intitutionSelected = GlobalMemory.to.haveInstitutionSelected();
      if (intitutionSelected == null) {
        Get.offAllNamed(Routes.splash);
        return;
      }
      var map = decript(
          event.notification.additionalData!["abc"],
          event.notification.additionalData!["iv"],
          GlobalMemory.to.institution.idinstitucion);
      var notification =
          NotificationResponseModel.fromJson(map["notificacion_encriptada"]);
      GlobalMemory.to.dataNotification = notification;
      if (Get.isRegistered<DashboardController>()) {
        if (GlobalMemory.to.dataNotification!.tab == Tab.comunicacion) {
          Get.find<DashboardController>().goToComunicationFromNotification(
              c: notification.datos,
              tab: notification.tab,
              idAccessType: notification.idAccessType,
              idRepresentative: notification.idpersonaEstudiante,
              idpersona: notification.idpersona,
              idRol: notification.idRol,
              gotoChat: notification.comunicacionBidireccional);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
      }
      saveError(
          action: "notifiction",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "setNotificationOpenedHandler one_signal_service",
          token: dashboardController.modules.token);
    }
  });

  OneSignal.Notifications.addForegroundWillDisplayListener((event) {
    // print('FOREGROUND HANDLER CALLED WITH: ${event}');

    // Reemplazo de setNotificationWillShowInForegroundHandler
    event
        .preventDefault(); // Puedes evitar mostrarla automáticamente si quieres

    // Mostrarla manualmente
    OneSignal.Notifications.displayNotification(
        event.notification.notificationId);

    /// Display Notification, send null to not display
    // event.complete(event.notification);

    try {
      if (Get.isRegistered<HomeController>()) {
        // para el representante o estudiante,  tengo que preguntar porque puede que la app este terminada y para mas que todo es para no generar errores inecesarios
        var map = decript(
            event.notification.additionalData!["abc"],
            event.notification.additionalData!["iv"],
            GlobalMemory.to.institution.idinstitucion);
        var notification =
            NotificationResponseModel.fromJson(map["notificacion_encriptada"]);

        if (notification.comunicacionBidireccional) {
          // si tengo registrada pa page del detail de la comunicacion
          if (Get.isRegistered<ComunicationChatController>()) {
            var cc = Get.find<ComunicationChatController>();
            Comunication comunication = notification.datos as Comunication;
            if (cc.comunication.id == notification.datos.id) {
              // esto no hay que hacer porque es una respuesta del repre no es la mia misma jeje
              // var respuesta = cc.messagesWidget.firstWhereOrNull((element) =>
              //     element.idMessage == cc.idResponseSelected.value);
              // respuesta?.subrespuestas!.add(
              //   Respuesta(
              //     comentario: notification
              //         .datos.respuestas[0].subRespuestas[0].comentario,
              //   ),
              // );
              var respuesta = comunication.respuestas![0];
              cc.encolarResponse(respuesta);
            }
          }
        } else {
          if (notification.idpersonaEstudiante !=
              dashboardController.representativeSelected?.idpersonaEstudiante) {
            return;
          }
          var hc = Get.find<HomeController>();
          var cc = Get.find<ComunicationsController>();
          if (notification.tab == Tab.comunicacion) {
            hc.addComunication(notification.datos);
            cc.addComunication(notification.datos);
            // Get.find<ComunicationsController>().comunications.insert(0, nueva);
            // add to list por fecha
          }
        }

        // para el personal
      } else if (Get.isRegistered<HomePersonalController>()) {
        // si es para el personal, tengo que preguntar porque puede que la app este terminada y para mas que todo es para no generar errores inecesarios`
        var map = decript(
            event.notification.additionalData!["abc"],
            event.notification.additionalData!["iv"],
            GlobalMemory.to.institution.idinstitucion);
        var notification =
            NotificationResponseModel.fromJson(map["notificacion_encriptada"]);

        // si tengo registrado la page personal detail comunication controller
        if (Get.isRegistered<PersonalComunicationChatController>()) {
          var pccc = Get.find<PersonalComunicationChatController>();
          if (pccc.comunication.idEncabezado ==
              notification.datos.idEncabezado) {
            // esto no hay que hacer porque es una respuesta del repre no es la mia misma jeje
            // var respuesta = pcdc.messagesWidget.firstWhereOrNull((element) =>
            //     element.idMessage == pcdc.idResponseSelected.value);
            // respuesta?.subrespuestas!.add(
            //   Respuesta(
            //     comentario: notification
            //         .datos.respuestas[0].subRespuestas[0].comentario,
            //   ),
            // );
            var respuesta = notification.datos.respuestas[0] as Respuesta;
            pccc.encolarResponse(respuesta);
          }
        }
      }

      // else if (Get.isRegistered<PersonalComunicationController>()) {
      //   var map = decript(event.notification.additionalData!["abc"], event.notification.additionalData!["iv"],
      //       GlobalMemory.to.institution.idinstitucion);
      //   var notification = NotificationResponseModel.fromJson(map["notificacion_encriptada"]);
      //   if (notification.idpersona != null) {
      //     // quiere decir que es una not para el personal osea yo
      //     var cc = Get.find<PersonalComunicationController>();
      //     cc.addComunication(notification.datos);
      //   }
      // }
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
      }
      saveError(
          action: "notifiction",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso:
              "setNotificationWillShowInForegroundHandler one_signal_service",
          token: dashboardController.modules.token);
    }
  });

  OneSignal.InAppMessages.addClickListener((action) {
    //   this.setState(() {
    // });
    //  para que sirve setInAppMessageClickedHandler
    //  https://documentation.onesignal.com/docs/flutter-sdk#section--setinappmessageclickedhandler-
  });
  OneSignal.initialize(apiKey);

  await OneSignal.Notifications.requestPermission(true);
  // concenso permiso para notificaciones pop up
  // await OneSignal.shared.consentGranted(true);
  // await OneSignal.shared.setRequiresUserPrivacyConsent(true);

  // iOS-only method to open launch URLs in Safari when set to false
  // if is ios
  if (GetPlatform.isIOS) {
    // await OneSignal.shared.setLaunchURLsInApp(false);
    OneSignal.User.pushSubscription.optIn(); // Asegura recepción en iOS
  }
  // OneSignal.shared.setLaunchURLsInApp(false);
}

decript(String encripted, String ivApi, int idInstitution) {
  var llave1 = "\$\$elize_es_el_camino\$\$$idInstitution";
  var mykey = llave1 + "1234567890".substring(0, 32 - llave1.length);
  // var mykey = "1234567890-=1234567890-=12345678";
  // var myIv = "1234567890-=1234";

  // final generator = PBKDF2(hashAlgorithm: sha1);
  final key = aes.Key.fromUtf8(mykey);
  final iv = aes.IV.fromUtf8(ivApi);

  final encrypter =
      aes.Encrypter(aes.AES(key, mode: aes.AESMode.cbc, padding: 'PKCS7'));

  final decrypted = encrypter.decrypt64(encripted, iv: iv);

  // string to map
  var map = json.decode(decrypted);
  return map;

  // var id = GlobalMemory.to.haveInstitutionSelected();
  // var idInstitution =
  //     id != null ? GlobalMemory.to.institutions![id].idinstitucion : 0;
}

Future<void> setDeviceId() async {
  await 2
      .delay(); // Espera 3 segundos para asegurarse de que OneSignal esté inicializado
  final deviceState = OneSignal.User.pushSubscription.id;
  if (deviceState == null || deviceState.isEmpty) {
    // return
    // await OneSignal.logout();
    return;
  }
  GlobalMemory.to.userIdDevice = deviceState;
}
