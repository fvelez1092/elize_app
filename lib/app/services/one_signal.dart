import 'dart:convert';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/notification_response_model.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/modules/active-chats/controllers/active_chats_controller.dart';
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
import 'package:get/get.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:logger/logger.dart';

final logger = Logger();

Future<void> inicializeOneSignal(String apiKey) async {
  try {
    if (!kReleaseMode) {
      OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
    }

    // ✅ FIX: Inicializar OneSignal ANTES de configurar listeners
    OneSignal.initialize(apiKey);
    
    // ✅ FIX: Esperar un momento para que se complete la inicialización
    await Future.delayed(Duration(milliseconds: 500));
    
    // Ahora configurar los listeners
    _setupNotificationClickListener();
    _setupForegroundNotificationListener();
    _setupInAppMessageListener();

    await OneSignal.Notifications.requestPermission(true);

    if (GetPlatform.isIOS) {
      OneSignal.User.pushSubscription.optIn();
    }
    
    logger.i('✅ OneSignal inicializado correctamente');
  } catch (e, s) {
    logger.e('''
❌ ERROR INICIALIZANDO ONESIGNAL:
 • Error: $e
 • Stack: $s
    ''');
  }
}

void _setupNotificationClickListener() {
  try {
    OneSignal.Notifications.addClickListener((event) async {
      try {
        GlobalMemory.to.haveInstitutions();
        int? intitutionSelected = GlobalMemory.to.haveInstitutionSelected();
        if (intitutionSelected == null) {
          Get.offAllNamed(Routes.splash);
          return;
        }

        var map = _decryptNotificationData(
          event.notification.additionalData!["abc"],
          event.notification.additionalData!["iv"],
          GlobalMemory.to.institution.idinstitucion,
        );

        var notification =
            NotificationResponseModel.fromJson(map["notificacion_encriptada"]);
        GlobalMemory.to.dataNotification = notification;

        if (Get.isRegistered<DashboardController>()) {
          if (GlobalMemory.to.dataNotification!.tab == Tab.comunicacion) {
            bool isChat = notification.comunicacionBidireccional;

            if (isChat) {
              Get.find<DashboardController>().goToComunicationFromNotification(
                c: notification.datos,
                tab: notification.tab,
                idAccessType: notification.idAccessType,
                idRepresentative: notification.idpersonaEstudiante,
                idpersona: notification.idpersona,
                idRol: notification.idRol,
                gotoChat: true,
              );
            } else {
              Get.find<DashboardController>().goToComunicationFromNotification(
                c: notification.datos,
                tab: notification.tab,
                idAccessType: notification.idAccessType,
                idRepresentative: notification.idpersonaEstudiante,
                idpersona: notification.idpersona,
                idRol: notification.idRol,
                gotoChat: false,
              );
            }
          }
        }
      } catch (e, s) {
        if (kDebugMode) {
          logger.e(e);
        }
        saveError(
          action: "notifiction",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "setNotificationOpenedHandler one_signal_service",
          token: dashboardController.modules.token,
        );
      }
    });
  } catch (e) {
    logger.w('⚠️ Error configurando click listener: $e');
  }
}

void _setupForegroundNotificationListener() {
  OneSignal.Notifications.addForegroundWillDisplayListener((event) {
    event.preventDefault();
    OneSignal.Notifications.displayNotification(
        event.notification.notificationId);

    try {
      if (Get.isRegistered<HomeController>()) {
        _handleRepresentativeNotification(event);
      } else if (Get.isRegistered<HomePersonalController>()) {
        _handlePersonalNotification(event);
      }
    } catch (e, s) {
      if (kDebugMode) {
        logger.e('''
ERROR EN NOTIFICACIÓN FOREGROUND:
 • Error: $e
 • Stack: $s
 • Tipo error: ${e.runtimeType}
        ''');
      }
      saveError(
        action: "notifiction",
        error: e.toString(),
        stackTrace: s.toString(),
        proceso:
            "setNotificationWillShowInForegroundHandler one_signal_service",
        token: dashboardController.modules.token,
      );
    }
  });
}

void _setupInAppMessageListener() {
  OneSignal.InAppMessages.addClickListener((action) {
    // InApp message click handler
  });
}

void _handleRepresentativeNotification(OSNotificationWillDisplayEvent event) {
  var map = _decryptNotificationData(
    event.notification.additionalData!["abc"],
    event.notification.additionalData!["iv"],
    GlobalMemory.to.institution.idinstitucion,
  );

  var notification =
      NotificationResponseModel.fromJson(map["notificacion_encriptada"]);

  if (notification.comunicacionBidireccional) {
    _handleBidirectionalCommunication(notification);
  } else {
    _handleRegularCommunication(notification);
  }
}

void _handleBidirectionalCommunication(NotificationResponseModel notification) {
  // Verificar si es un chat de representantes/estudiantes
  if (Get.isRegistered<ComunicationChatController>()) {
    var cc = Get.find<ComunicationChatController>();

    // Solo procesar si los datos son del tipo Comunication (representantes)
    if (notification.datos is Comunication) {
      Comunication comunication = notification.datos;

      if (cc.comunication.id == notification.datos.id) {
        logger.i('''
        🔥 [CHAT EN TIEMPO REAL - REPRESENTANTE] Mensaje recibido en chat activo:'
        📧 Comunicación ID: ${cc.comunication.id}
        👤 Emisor: ${comunication.respuestas?[0].nombres ?? "Desconocido"}
        💬 Mensaje: ${comunication.respuestas?[0].comentario ?? "Sin contenido"}''');

        var respuesta = comunication.respuestas![0];
        cc.encolarResponse(respuesta);

        logger.i('✅ Mensaje agregado al chat de representante en tiempo real');
      }
    }
  }

  // Verificar si es un chat de docentes/personal
  if (Get.isRegistered<PersonalComunicationChatController>()) {
    var pccc = Get.find<PersonalComunicationChatController>();

    // Solo procesar si los datos son del tipo PersonalComunication (docentes)
    if (notification.datos is PersonalComunication) {
      PersonalComunication personalComunication = notification.datos;

      if (pccc.comunication.idEncabezado == personalComunication.idEncabezado) {
        print(
            '🔥 [CHAT EN TIEMPO REAL - DOCENTE] Mensaje recibido en chat activo:');
        print('   📧 Comunicación ID: ${pccc.comunication.idEncabezado}');
        print(
            '   👤 Emisor: ${personalComunication.respuestas?[0].nombres ?? "Desconocido"}');
        print(
            '   💬 Mensaje: ${personalComunication.respuestas?[0].comentario ?? "Sin contenido"}');

        var respuesta = personalComunication.respuestas![0];
        pccc.encolarResponse(respuesta);

        print('   ✅ Mensaje agregado al chat de docente en tiempo real');
      }
    }
  }

  // Refrescar la lista de chats activos para ambos tipos de usuario
  if (Get.isRegistered<ActiveChatsController>()) {
    var activeChatsController = Get.find<ActiveChatsController>();
    print('🔥 [CHATS ACTIVOS] Refrescando lista por mensaje en tiempo real');
    activeChatsController.refreshActiveChats();
  }
}

void _handleRegularCommunication(NotificationResponseModel notification) {
  if (notification.idpersonaEstudiante !=
      dashboardController.representativeSelected?.idpersonaEstudiante) {
    return;
  }

  var hc = Get.find<HomeController>();
  var cc = Get.find<ComunicationsController>();

  if (notification.tab == Tab.comunicacion) {
    hc.addComunication(notification.datos);
    cc.addComunication(notification.datos);

    if (Get.isRegistered<ActiveChatsController>()) {
      var activeChatsController = Get.find<ActiveChatsController>();
      activeChatsController.refreshActiveChats();
    }
  }
}

void _handlePersonalNotification(OSNotificationWillDisplayEvent event) {
  var map = _decryptNotificationData(
    event.notification.additionalData!["abc"],
    event.notification.additionalData!["iv"],
    GlobalMemory.to.institution.idinstitucion,
  );

  var notification =
      NotificationResponseModel.fromJson(map["notificacion_encriptada"]);

  // Manejar notificaciones de chat bidireccional para docentes
  if (notification.comunicacionBidireccional) {
    if (Get.isRegistered<PersonalComunicationChatController>()) {
      var pccc = Get.find<PersonalComunicationChatController>();

      // ✅ VERIFICACIÓN DELICADA: Validar que coincidan tanto comunicación como estudiante
      bool isSameCommunication = notification.datos is PersonalComunication &&
          pccc.comunication.idEncabezado == notification.datos.idEncabezado;

      // ⚡ NUEVA VERIFICACIÓN: Validar idPersonaEstudiante para evitar mensajes cruzados
      bool isSameStudent =
          true; // Por defecto true para no romper funcionamiento existente
      if (notification.idpersonaEstudiante != null &&
          pccc.idPersonaEstudiante > 0) {
        // FIX: Convertir a int de forma segura para evitar error de tipo
        int? notificationStudentId;
        if (notification.idpersonaEstudiante is String) {
          notificationStudentId = int.tryParse(notification.idpersonaEstudiante.toString());
        } else if (notification.idpersonaEstudiante is int) {
          notificationStudentId = notification.idpersonaEstudiante as int;
        }
        
        if (notificationStudentId != null) {
          isSameStudent = pccc.idPersonaEstudiante == notificationStudentId;
        }
      }

      if (isSameCommunication && isSameStudent) {
        PersonalComunication personalComunication = notification.datos;
        logger.w('''🔥 [NOTIFICACIÓN PERSONAL - CHAT] Mensaje válido recibido:
          📧 Encabezado ID: ${pccc.comunication.idEncabezado}
          👤 Estudiante ID: ${notification.idpersonaEstudiante ?? "Sin especificar"}
          💬 Mensaje: ${personalComunication.respuestas?[0].comentario ?? "Sin contenido"}''');

        var respuesta = personalComunication.respuestas![0];
        pccc.encolarResponse(respuesta);
      } else {
        logger.e('''⚠️ [NOTIFICACIÓN PERSONAL - CHAT] Mensaje ignorado:
           📧 Comunicación coincide: $isSameCommunication
           👤 Estudiante coincide: $isSameStudent
           🚫 No se procesó el mensaje para evitar duplicados''');
      }
    }
  } else {
    // Manejar notificaciones regulares para docentes
    if (Get.isRegistered<ComunicationsController>()) {
      var cc = Get.find<ComunicationsController>();
      cc.addComunication(notification.datos);
      print('🔥 [NOTIFICACIÓN PERSONAL - REGULAR] Comunicación agregada');
    }
  }

  // Refrescar la lista de chats activos para docentes
  if (Get.isRegistered<ActiveChatsController>()) {
    var activeChatsController = Get.find<ActiveChatsController>();
    print('🔥 [CHATS ACTIVOS - PERSONAL] Refrescando lista por notificación');
    activeChatsController.refreshActiveChats();
  }
}

Map<String, dynamic> _decryptNotificationData(
    String encripted, String ivApi, int idInstitution) {
  var llave1 = "\$\$elize_es_el_camino\$\$$idInstitution";
  var mykey = llave1 + "1234567890".substring(0, 32 - llave1.length);

  final key = aes.Key.fromUtf8(mykey);
  final iv = aes.IV.fromUtf8(ivApi);
  final encrypter =
      aes.Encrypter(aes.AES(key, mode: aes.AESMode.cbc, padding: 'PKCS7'));

  final decrypted = encrypter.decrypt64(encripted, iv: iv);
  var map = json.decode(decrypted);
  return map;
}

Future<void> setDeviceId() async {
  await 2.delay();
  final deviceState = OneSignal.User.pushSubscription.id;
  if (deviceState == null || deviceState.isEmpty) {
    return;
  }
  GlobalMemory.to.userIdDevice = deviceState;
}
