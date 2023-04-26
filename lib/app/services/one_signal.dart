import 'dart:convert';

import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/comunication_response_model.dart';
import 'package:elize/app/data/models/notification_response_model.dart';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/home/controllers/home_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:flutter/foundation.dart' show kReleaseMode;

import 'package:encrypt/encrypt.dart' as aes;
import 'package:hex/hex.dart';
import 'package:password_hash_plus/password_hash_plus.dart';

Future<void> inicializeOneSignal(String apiKey) async {
  //Remove this method to stop OneSignal Debugging
  if (!kReleaseMode) {
    OneSignal.shared.setLogLevel(OSLogLevel.verbose, OSLogLevel.none);
  }

  OneSignal.shared
      .setNotificationOpenedHandler((OSNotificationOpenedResult result) async {
    // this will be called whenever a notification is opened/button pressed.
    // try {
    // print('NOTIFICATION OPENED HANDLER CALLED WITH: ${result}');
    // forsar error
    // throw Exception("error");
    // Get.offAllNamed(Routes.splash);
    // showModal("title", "message");
    // while (!Get.isRegistered<DashboardController>()) {}
    // esperate hasta que se registre el controlador
    var haveinstitutions = GlobalMemory.to.haveInstitutions();
    int? intitutionSelected = GlobalMemory.to.haveInstitutionSelected();
    if (intitutionSelected == null) {
      Get.offAllNamed(Routes.splash);
      return;
    }
    var map =
        decript(result.notification, GlobalMemory.to.institution.idinstitucion);
    var notification =
        NotificationResponseModel.fromJson(map["notificacion_encriptada"]);

    // await GlobalMemory.to.saveNotification(notification);
    // while (!Get.isRegistered<DashboardController>()) {}
    // var dashboardController = Get.find<DashboardController>();
    // try {
       GlobalMemory.to.dataNotification = notification;
    if (Get.isRegistered<DashboardController>()) {
      Get.find<DashboardController>().gotoNotification(
        c: Comunication.fromJson(notification.datos.toJson()),
        tab: notification.tab,
        idRepresentative: notification.datos.idpersonaEstudiante,
      );
    } 
    // else {
     
      // int? idRepresentative = GlobalMemory.to.haveIdRepresentative();
      // if (idRepresentative != notification.datos.idpersonaEstudiante){


      // }
     
    // }
    // } catch (e) {

    // }
  });

  OneSignal.shared.setNotificationWillShowInForegroundHandler(
      (OSNotificationReceivedEvent event) {
    print('FOREGROUND HANDLER CALLED WITH: ${event}');

    /// Display Notification, send null to not display
    event.complete(event.notification);
 
    var map =
        decript(event.notification, GlobalMemory.to.institution.idinstitucion);
    var notification =
        NotificationResponseModel.fromJson(map["notificacion_encriptada"]);

    if (Get.isRegistered<HomeController>()) {
      if (notification.datos.idpersonaEstudiante ==
          dashboardController.representativeSelected.idpersonaEstudiante) {
        var hc = Get.find<HomeController>();
        var cc = Get.find<ComunicationsController>();
        if (notification.tab == Tab.COMUNICACION) {
          Comunication nueva = Comunication(
              id: notification.datos.id,
              asunto: notification.datos.asunto,
              tipoComunicacion: notification.datos.tipoComunicacion,
              comunicado: notification.datos.comunicado,
              fechaComunicacion: notification.datos.fechaComunicacion,
              comunicado2: null,
              prioridadComunicacion: notification.datos.prioridadComunicacion,
              visto: false,
              archivos: false);
          hc.addComunication(nueva);
          cc.addComunication(nueva);
          // Get.find<ComunicationsController>().comunications.insert(0, nueva);
          // add to list por fecha
        }
        // Get.find<ComunicationsController>().comunications.refresh();

        // listcomunication.refresh();
      }
    }
    // if (notification.tab == Tab.COMUNICACION) {
    //   var listcomunication =
    //       Get.find<ComunicationsController>().dontReadComunications;
    //   listcomunication.add(Comunication(
    //     id: notification.datos.id,
    //     asunto: notification.datos.asunto,
    //     tipoComunicacion: notification.datos.tipoComunicacion,
    //     comunicado: notification.datos.comunicado,
    //     fechaComunicacion: notification.datos.fechaComunicacion,
    //     comunicado2: null,
    //     prioridadComunicacion: notification.datos.prioridadComunicacion,
    //     visto: true,
    //     archivos: false
    //   ));
    //   listcomunication.refresh();
    // }

    //  var complete = (OSNotification notification) => notification;

    //  save notification in global memory
    //  GlobalMemory.to.box.write( 'notification', event.notification);
    //      this.setState(() {
    // });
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

decript(OSNotification result, int idInstitution) {
  var mykey = "\$\$elize_es_el_camino\$\$$idInstitution";

  final generator = PBKDF2(hashAlgorithm: sha1);
  final key = aes.Key.fromBase16(
      HEX.encode(generator.generateKey(mykey, mykey, 1, 32)));
  final iv =
      aes.IV.fromBase16(HEX.encode(generator.generateKey(mykey, mykey, 1, 16)));

  final encrypter =
      aes.Encrypter(aes.AES(key, mode: aes.AESMode.cbc, padding: 'PKCS7'));

  final decrypted = encrypter.decrypt64(result.additionalData!["abc"], iv: iv);

  // string to map
  var map = json.decode(decrypted);
  return map;

  // var id = GlobalMemory.to.haveInstitutionSelected();
  // var idInstitution =
  //     id != null ? GlobalMemory.to.institutions![id].idinstitucion : 0;
}

Future<void> setDeviceId() async {
  GlobalMemory.to.userIdDevice =
      await OneSignal.shared.getDeviceState().then((value) => value?.userId);
}
