import 'dart:convert';
import 'dart:typed_data';

import 'package:blowfish_ecb/blowfish_ecb.dart';
import 'package:elize/app/data/global_memory.dart';
import 'package:get/get.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:flutter/foundation.dart' show kReleaseMode;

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
    var key = "di_que_eres_mi_perra$idInstitution";
    // // decode whit blowfish key di_que_eres_mi_perra
    // var blowfish = BlowfishECB(
    //      Uint8List.fromList(key.codeUnits));

    // String  data = result.notification.additionalData!["abc"];

    // var decoded = blowfish.decode(
    //     base64.decode(data));

    // // uint8list to map
    // var map = json.decode(utf8.decode(decoded));

    Uint8List claveSecretaBytes = Uint8List.fromList(key.codeUnits);
    List<int> mensajeCifradoBytes =
        base64.decode(result.notification.additionalData!["abc"]);
    final blowfish = BlowfishECB(Uint8List.fromList(utf8.encode(key)));
    var decryptedData =
        blowfish.decode(result.notification.additionalData!["abc"]);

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
