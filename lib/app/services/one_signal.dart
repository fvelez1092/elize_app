import 'dart:convert';

import 'package:elize/app/data/models/notification_response_model.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/data/global_memory.dart';
import 'package:get/get.dart';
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
      .setNotificationOpenedHandler((OSNotificationOpenedResult result) {
    print('NOTIFICATION OPENED HANDLER CALLED WITH: ${result}');

    var id = GlobalMemory.to.haveInstitutionSelected();
    var idInstitution =
        id != null ? GlobalMemory.to.institutions![id].idinstitucion : 0;
    var mykey = "\$\$elize_es_el_camino\$\$$idInstitution";
    // // decode whit blowfish key di_que_eres_mi_perra
    // var blowfish = BlowfishECB(
    //      Uint8List.fromList(key.codeUnits));

    // String  data = result.notification.additionalData!["abc"];

    // var decoded = blowfish.decode(
    //     base64.decode(data));

    // // uint8list to map
    // var map = json.decode(utf8.decode(decoded));

    // Crear una instancia de AES
    // Clave de cifrado

    final generator = PBKDF2(hashAlgorithm: sha1);
    final key = aes.Key.fromBase16(
        HEX.encode(generator.generateKey(mykey, mykey, 1, 32)));
    final iv = aes.IV
        .fromBase16(HEX.encode(generator.generateKey(mykey, mykey, 1, 16)));

    final encrypter =
        aes.Encrypter(aes.AES(key, mode: aes.AESMode.cbc, padding: 'PKCS7'));

    final decrypted =
        encrypter.decrypt64(result.notification.additionalData!["abc"], iv: iv);
    

    // string to map
    var map = json.decode(decrypted);



    // ir a una pagina
    Get.offAllNamed(
      Routes.splash,
      arguments: NotificationResponseModel.fromJson(map),
    );

    GlobalMemory.to.debugLabelString.value =
        "Opened notification: \n${result.notification.jsonRepresentation().replaceAll("\\n", "\n")}";
    // });
  });

  OneSignal.shared.setNotificationWillShowInForegroundHandler(
      (OSNotificationReceivedEvent event) {
    print('FOREGROUND HANDLER CALLED WITH: ${event}');

    /// Display Notification, send null to not display
    event.complete(event.notification);
    //  complete = (OSNotification notification) => notification;

    //      this.setState(() {
    GlobalMemory.to.debugLabelString.value =
        "Notification received in foreground notification: \n${event.notification.jsonRepresentation().replaceAll("\\n", "\n")}";
    // });
  });

  OneSignal.shared.setInAppMessageClickedHandler((OSInAppMessageAction action) {
    //   this.setState(() {
    GlobalMemory.to.debugLabelString.value =
        "In App Message Clicked: \n${action.jsonRepresentation().replaceAll("\\n", "\n")}";
    // });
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

Future<void> setDeviceId() async {
  GlobalMemory.to.userIdDevice =
      await OneSignal.shared.getDeviceState().then((value) => value?.userId);
}
