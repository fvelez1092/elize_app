import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/providers/modules_provider.dart';
import 'package:elize/app/data/providers/representative/user_provider.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:elize/app/services/one_signal.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_localizations/flutter_localizations.dart';
// ignore: depend_on_referenced_packages
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //  ByteData data = await PlatformAssetBundle().load('assets/ca/lets-encrypt-r3.pem');
  // SecurityContext.defaultContext.setTrustedCertificatesBytes(data.buffer.asUint8List());

  await GetStorage.init();
  Get.put(UserProvider());
  // TODO: crear y implementar logica de globalmemoryRepresentative y globalmemoryPersonal para solo inyectar lo necesario y con un lazyput para que si no se usa no se inyecte
  Get.put(GlobalMemory());
  Get.put(ModulesProvider());
  Get.put(ConnectionSubscriptionController());

  // await initNotifications();
  await inicializeOneSignal("a11e7c78-5215-4447-b597-bfca883a5752");

  // Plugin must be initialized before using
  // await FlutterDownloader.initialize(
  //     // debug:
  //     //     true, // optionaphomel: set to false to disable printing logs to console (default: true)
  //     // ignoreSsl:
  //     //     true // option: set to false to disable working with http links (default: false)
  //     );
  initializeDateFormatting().then((_) => (runApp(
        GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Elize",
          // locale: const Locale('es', 'ES'),
          // localizationsDelegates: const [
          //   DefaultMaterialLocalizations.delegate,
          //   DefaultWidgetsLocalizations.delegate,
          // ],
          // locale: Get.deviceLocale,
          // fallbackLocale: const Locale('es', 'ES'),

          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          // supportedLocales: const [
          //   Locale('es'),
          //   Locale('en'),
          // ],

          locale: const Locale('es', ''), // Idioma predeterminado
          fallbackLocale: const Locale('es', ''), // Idioma de respaldo
          supportedLocales: const [
            // Locale('en', ''), // Inglés
            Locale('es', ''), // Español
            // Agregue más localizaciones según sea necesario
          ],

          theme: lightTheme,
          // darkTheme: darkTheme,
          initialRoute: AppPages.initial,

          getPages: AppPages.routes,
          defaultTransition: Transition.rightToLeft,
          transitionDuration: const Duration(milliseconds: 225),
          
          builder: EasyLoading.init(
              // builder: DevicePreview.appBuilder,
              ),
        ),
      )));

  configLoading();
}

void configLoading() {
  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 1500)
    ..indicatorType = EasyLoadingIndicatorType.ring
    ..loadingStyle = EasyLoadingStyle.custom
    ..indicatorColor
    ..indicatorSize = 45.0
    ..radius = 10.0
    // ..progressColor = Colors.yellow
    ..backgroundColor = Get.theme.colorScheme.surface
    ..indicatorColor = ColorsApp.orange
    ..textColor = Colors.black
    ..maskColor = Get.theme.colorScheme.primary
    ..userInteractions = false

    // ..userInteractions = false

    //dont can let back
    ..dismissOnTap = true;
  // ..customAnimation = CustomAnimation();
}
