// import "package:flutter/material.dart";
// import "package:flutter_local_notifications/flutter_local_notifications.dart";

// final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//     FlutterLocalNotificationsPlugin();

// // inicialize
// Future<void> initNotifications() async {
//   const AndroidInitializationSettings initializationSettingsAndroid =
//       AndroidInitializationSettings('app_icon_notification');

//   const DarwinInitializationSettings initializationSettingsIOS =
//       DarwinInitializationSettings();

//   const InitializationSettings initializationSettings = InitializationSettings(
//       android: initializationSettingsAndroid, iOS: initializationSettingsIOS);

//   await flutterLocalNotificationsPlugin.initialize(initializationSettings);
// }

// // show notification
// Future<void> showNotification(
//     {required String title, required String description}) async {
//   const AndroidNotificationDetails androidPlatformChannelSpecifics =
//       AndroidNotificationDetails(
//     'your channel id',
//     'your channel name',
//     channelDescription: 'your channel description',
//     importance: Importance.max,
//     priority: Priority.high,
//     category: AndroidNotificationCategory.system,
//     ticker: 'ticker',
//     color: Colors.red,
//     // colorized: false,
//     fullScreenIntent: true,
//     // actions: <AndroidNotificationAction>[
//     //   AndroidNotificationAction(
//     //     "id",
//     //     "ok",
//     //     titleColor: Colors.blue,
//     //     cancelNotification: true,
//     //     inputs: <AndroidNotificationActionInput>[
//     //       AndroidNotificationActionInput(
//     //         label: "prueba",

//     //       ),
//     //     ],
//     //   ),
//     // ],
//   );

//   const DarwinNotificationDetails iOSPlatformChannelSpecifics =
//       DarwinNotificationDetails();

//   const NotificationDetails platformChannelSpecifics = NotificationDetails(
//       android: androidPlatformChannelSpecifics,
//       iOS: iOSPlatformChannelSpecifics);

//   await flutterLocalNotificationsPlugin.show(
//     0,
//     title,
//     description,
//     platformChannelSpecifics,
//     payload: 'item x',
//   );
// }
