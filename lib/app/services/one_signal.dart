import 'dart:convert';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/notification_response_model.dart';
import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/representative/home/controllers/home_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:encrypt/encrypt.dart' as aes;
import 'package:flutter/foundation.dart' show kReleaseMode, kDebugMode;
import 'package:get/get.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

Future<void> inicializeOneSignal(String apiKey) async {
  //Remove this method to stop OneSignal Debugging
  if (!kReleaseMode) {
    OneSignal.shared.setLogLevel(OSLogLevel.verbose, OSLogLevel.none);
  }

  OneSignal.shared.setNotificationOpenedHandler((OSNotificationOpenedResult result) async {
    try {
      GlobalMemory.to.haveInstitutions();
      int? intitutionSelected = GlobalMemory.to.haveInstitutionSelected();
      if (intitutionSelected == null) {
        Get.offAllNamed(Routes.splash);
        return;
      }
      var map = decript(result.notification.additionalData!["abc"], result.notification.additionalData!["iv"],
          GlobalMemory.to.institution.idinstitucion);
      var notification = NotificationResponseModel.fromJson(map["notificacion_encriptada"]);
      GlobalMemory.to.dataNotification = notification;
      if (Get.isRegistered<DashboardController>()) {
        if (GlobalMemory.to.dataNotification!.tab == Tab.comunicacion) {
          Get.find<DashboardController>().goToComunicationFromNotification(
              c: notification.datos,
              tab: notification.tab,
              idAccessType: notification.idAccessType,
              idRepresentative: notification.idpersonaEstudiante,
              idpersona: notification.idpersona);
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

  OneSignal.shared.setNotificationWillShowInForegroundHandler((OSNotificationReceivedEvent event) {
    // print('FOREGROUND HANDLER CALLED WITH: ${event}');

    /// Display Notification, send null to not display
    event.complete(event.notification);

    try {
      if (Get.isRegistered<HomeController>()) {
        var map = decript(event.notification.additionalData!["abc"], event.notification.additionalData!["iv"],
            GlobalMemory.to.institution.idinstitucion);
        var notification = NotificationResponseModel.fromJson(map["notificacion_encriptada"]);
        if (notification.idpersonaEstudiante == dashboardController.representativeSelected?.idpersonaEstudiante) {
          var hc = Get.find<HomeController>();
          var cc = Get.find<ComunicationsController>();
          if (notification.tab == Tab.comunicacion) {
            hc.addComunication(notification.datos);
            cc.addComunication(notification.datos);
            // Get.find<ComunicationsController>().comunications.insert(0, nueva);
            // add to list por fecha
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
          proceso: "setNotificationWillShowInForegroundHandler one_signal_service",
          token: dashboardController.modules.token);
    }
  });

  OneSignal.shared.setInAppMessageClickedHandler((OSInAppMessageAction action) {
    //   this.setState(() {
    // });
    //  para que sirve setInAppMessageClickedHandler
    //  https://documentation.onesignal.com/docs/flutter-sdk#section--setinappmessageclickedhandler-
  });
  await OneSignal.shared.setAppId(apiKey);

  await OneSignal.shared.promptUserForPushNotificationPermission();
  // concenso permiso para notificaciones pop up
  // await OneSignal.shared.consentGranted(true);
  // await OneSignal.shared.setRequiresUserPrivacyConsent(true);

  // iOS-only method to open launch URLs in Safari when set to false
  // if is ios
  if (GetPlatform.isIOS) {
    await OneSignal.shared.setLaunchURLsInApp(false);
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

  final encrypter = aes.Encrypter(aes.AES(key, mode: aes.AESMode.cbc, padding: 'PKCS7'));

  final decrypted = encrypter.decrypt64(encripted, iv: iv);

  // string to map
  var map = json.decode(decrypted);
  return map;

  // var id = GlobalMemory.to.haveInstitutionSelected();
  // var idInstitution =
  //     id != null ? GlobalMemory.to.institutions![id].idinstitucion : 0;
}

Future<void> setDeviceId() async {
  GlobalMemory.to.userIdDevice = await OneSignal.shared.getDeviceState().then((value) => value?.userId);
}
