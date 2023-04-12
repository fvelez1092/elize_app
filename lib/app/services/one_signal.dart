import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/services/local_notification.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:flutter/foundation.dart' show kReleaseMode;

void inicializeOneSignal(String apiKey)async {
  //Remove this method to stop OneSignal Debugging
  if (!kReleaseMode) {
    OneSignal.shared.setLogLevel(OSLogLevel.verbose, OSLogLevel.none);
  }
  OneSignal.shared.setAppId(apiKey);

  // get id device
  // await setDeviceId();

// The promptForPushNotificationsWithUserResponse function will show the iOS or Android push notification prompt. We recommend removing the following code and instead using an In-App Message to prompt for notification permission
  OneSignal.shared.promptUserForPushNotificationPermission().then((accepted) {
    // print("Accepted permission: $accepted");
  });
}

Future<void> setDeviceId()async{
  GlobalMemory.to.userIdDevice = await OneSignal.shared.getDeviceState().then((value) => value?.userId);
}

void setNotificationWillShowInForegroundHandler() {
  OneSignal.shared.setNotificationWillShowInForegroundHandler(
      (OSNotificationReceivedEvent event) {
    // Will be called whenever a notification is received in foreground
    // Display Notification, pass null param for not displaying the notification
    event.complete(event.notification);
    print("Notification received in foreground");
    showNotification(title: event.notification.title??"no tengo titulo", description: event.notification.body??"no tengo descripcion");
  });
}

void openNotification() {
  OneSignal.shared
      .setNotificationOpenedHandler((OSNotificationOpenedResult result) {
    // will be called whenever a notification is opened/button pressed.
    print("Notification opened");
  });
}