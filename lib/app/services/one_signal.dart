import 'dart:convert';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/notification_response_model.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/modules/active-chats/controllers/active_chats_controller.dart';
import 'package:elize/app/modules/representative/comunications-chat/controllers/comunication_chat_controller.dart';
import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/personal/personal-comunication-chat/controllers/personal_comunication_chat_controller.dart';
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
        // FIX CONSERVADOR: Validar datos básicos antes de procesar
        if (event.notification.additionalData == null ||
            event.notification.additionalData!["abc"] == null ||
            event.notification.additionalData!["iv"] == null) {
          logger.e('''
            ❌ [VALIDACIÓN] Notificación con datos incompletos:
            📱 Additional Data: ${event.notification.additionalData}
            🚫 No se puede procesar - faltan datos de encriptación
          ''');
          return;
        }
        // Se asegura que las instituciones esten cargadas
        GlobalMemory.to.haveInstitutions();

        // Se asegura que una institución esté seleccionada
        int? intitutionSelected = GlobalMemory.to.haveInstitutionSelected();

        if (intitutionSelected == null) {
          logger.w('''
            ⚠️ [VALIDACIÓN] No hay institución seleccionada:
            🎯 Flujo: OneSignal click → Redirigir a splash para reconfigurar
          ''');
          Get.offAllNamed(Routes.splash);
          return;
        }

        // Se desencriptan los datos de la notificación
        var map = _decryptNotificationData(
          event.notification.additionalData!["abc"],
          event.notification.additionalData!["iv"],
          GlobalMemory.to.institution.idinstitucion,
        );

        logger.w('''
          🔍 [VALIDACIÓN (nada malo)] Datos desencriptados de la notificación:
          📦 Map resultado: ${map.keys.toList()}
        ''');

        // Validar que la desencriptación fue exitosa
        if (map.isEmpty || map["notificacion_encriptada"] == null) {
          logger.e('''
            ❌ [VALIDACIÓN] Falló la desencriptación de notificación:
            📦 Map resultado: ${map.keys.toList()}
            🚫 No se puede procesar
          ''');
          return;
        }

        var notification =
            NotificationResponseModel.fromJson(map["notificacion_encriptada"]);
        GlobalMemory.to.dataNotification = notification;

        logger.i('''
         🔔 [NOTIFICACIÓN CLICK] Procesando notificación:
          • Tipo usuario: ${GlobalMemory.to.isPersonal ? "Personal" : "Representante"}
          • Es chat: ${notification.comunicacionBidireccional}
          • ID Comunicación: ${_getCommunicationId(notification.datos)}
          • Asunto: "${notification.datos?.asunto ?? "Sin asunto"}"
          • Tab: ${notification.tab}
          • Estado App: ${Get.isRegistered<DashboardController>() ? "Dashboard registrado" : "App cerrada/inicializando"}
        ''');

        // Guardar notificación SIEMPRE para app cerrada
        if (!Get.isRegistered<DashboardController>()) {
          logger.w('''
            ⚠️ [APP CERRADA] Dashboard no registrado - Guardando notificación para procesamiento posterior
            🎯 Flujo: OneSignal click → GlobalMemory.dataNotification → (Esperar Dashboard)
            💾 Notificación guardada para cuando la app se inicialice completamente
          ''');
          // La notificación ya está guardada en GlobalMemory.to.dataNotification
          // El DashboardController la procesará cuando esté listo
          return;
        }

        if (Get.isRegistered<DashboardController>()) {
          if (GlobalMemory.to.dataNotification!.tab == Tab.comunicacion) {
            bool isChat = notification.comunicacionBidireccional;
            bool isPersonal = GlobalMemory.to.isPersonal;

              logger.i('''
                🚀 [NAVEGACIÓN A ${isChat ? "CHAT" : "COMUNICACION"}] → ${isChat ? "Chat bidireccional" : "Comunicación regular"} 
                🎯 Flujo: DashboardController.goToComunicationFromNotification() → gotoChat: ${isChat ? "true" : "false"}
                📱 Estado: Dashboard registrado y funcionando
                👤 Tipo usuario: ${isPersonal ? "Personal" : "Representante"}

                Los datos de la notificación son: 
                idAccessType: ${notification.idAccessType},
                idRepresentante: ${notification.idRepresentante} ,
                idPersonaEstudiante: ${notification.idpersonaEstudiante},
                idpersona: ${notification.idpersona},
                idRol: ${notification.idRol},
                gotoChat: $isChat,
              ''');

            Get.find<DashboardController>().goToComunicationFromNotification(
              c: notification.datos,
              tab: notification.tab,
              idAccessType: notification.idAccessType,
              idRepresentante: notification.idRepresentante,
              idPersonaEstudiante: notification.idpersonaEstudiante,
              idpersona: notification.idpersona,
              idRol: notification.idRol,
              gotoChat: isChat,
            );

          } else {
            logger.w('''
            ⚠️ [NAVEGACIÓN] Tab no es comunicación: ${notification.tab}
            🚫 No se procesará la navegación
            ''');
          }
        }
      } catch (e, s) {
        logger.e('''
          ❌ [ERROR NOTIFICACIÓN CLICK] Error procesando notificación:
            🔴 Error: $e
            📋 Stack: $s
            🎯 Acción: Guardando error para análisis
                  ''');

        if (kDebugMode) {
          logger.e(e);
        }

        // FIX CONSERVADOR: Mejorar manejo de errores con información del token
        var token = "no_token";
        try {
          if (Get.isRegistered<DashboardController>()) {
            token = Get.find<DashboardController>().modules.token;
          }
        } catch (tokenError) {
          logger.w(
              '⚠️ No se pudo obtener token para reporte de error: $tokenError');
        }

        saveError(
          action: "notifiction_click", // antes "notification"
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "setNotificationOpenedHandler one_signal_service",
          token: token,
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
    logger.i('''
  🔥 [TIEMPO REAL] Procesando comunicación bidireccional:
  • Tipo datos: ${notification.datos.runtimeType}
  • ID Comunicación: ${_getCommunicationId(notification.datos)}
    ''');

  // Verificar si es un chat de representantes/estudiantes
  if (Get.isRegistered<ComunicationChatController>()) {
    var cc = Get.find<ComunicationChatController>();

    // Solo procesar si los datos son del tipo Comunication (representantes)
    if (notification.datos is Comunication) {
      Comunication comunication = notification.datos;

      if (cc.comunication.id == notification.datos.id) {
        logger.i('''
🔥 [CHAT EN TIEMPO REAL - REPRESENTANTE] ✅ MENSAJE AGREGADO:
   📧 Comunicación ID: ${cc.comunication.id}
   👤 Emisor: ${comunication.respuestas?[0].nombres ?? "Desconocido"}
   💬 Mensaje: "${comunication.respuestas?[0].comentario ?? "Sin contenido"}"
   🎯 Flujo: OneSignal → _handleBidirectionalCommunication → ComunicationChatController.encolarResponse()
        ''');

        var respuesta = comunication.respuestas![0];
        cc.encolarResponse(respuesta);
      } else {
        logger.w('''
⚠️ [CHAT EN TIEMPO REAL - REPRESENTANTE] Mensaje ignorado:
   📧 Chat actual: ${cc.comunication.id} vs Notificación: ${notification.datos.id}
        ''');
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
        logger.i('''
🔥 [CHAT EN TIEMPO REAL - PERSONAL] ✅ MENSAJE AGREGADO:
   📧 Comunicación ID: ${pccc.comunication.idEncabezado}
   👤 Emisor: ${personalComunication.respuestas?[0].nombres ?? "Desconocido"}
   💬 Mensaje: "${personalComunication.respuestas?[0].comentario ?? "Sin contenido"}"
   🎯 Flujo: OneSignal → _handleBidirectionalCommunication → PersonalComunicationChatController.encolarResponse()
        ''');

        var respuesta = personalComunication.respuestas![0];
        pccc.encolarResponse(respuesta);
      } else {
        logger.w('''
⚠️ [CHAT EN TIEMPO REAL - PERSONAL] Mensaje ignorado:
   📧 Chat actual: ${pccc.comunication.idEncabezado} vs Notificación: ${personalComunication.idEncabezado}
        ''');
      }
    }
  }

  // Refrescar la lista de chats activos para ambos tipos de usuario
  if (Get.isRegistered<ActiveChatsController>()) {
    var activeChatsController = Get.find<ActiveChatsController>();
    logger.i('''
� [CHATS ACTIVOS] Refrescando lista por mensaje en tiempo real
   🎯 Flujo: OneSignal → _handleBidirectionalCommunication → ActiveChatsController.refreshActiveChats()
    ''');
    activeChatsController.refreshActiveChats();
  }
}

void _handleRegularCommunication(NotificationResponseModel notification) {
  logger.i('''
📢 [COMUNICACIÓN REGULAR] Procesando notificación de anuncio
   📋 Tipo: Comunicación unidireccional (no chat)
   🎯 Flujo: OneSignal → _handleRegularCommunication → HomeController/ComunicationsController
   🗂️ Datos: tab=${notification.tab}, idAccessType=${notification.idAccessType}
   👤 Estudiante: ${notification.idpersonaEstudiante}
    ''');

  if (notification.idpersonaEstudiante !=
      dashboardController.representativeSelected?.idpersonaEstudiante) {
    logger.w('''
⚠️ [COMUNICACIÓN REGULAR] Notificación ignorada:
   📧 Estudiante actual: ${dashboardController.representativeSelected?.idpersonaEstudiante}
   📧 Estudiante notificación: ${notification.idpersonaEstudiante}
    ''');
    return;
  }

  var hc = Get.find<HomeController>();
  var cc = Get.find<ComunicationsController>();

  if (notification.tab == Tab.comunicacion) {
    logger.i('''
📨 [COMUNICACIÓN REGULAR] ✅ Agregando comunicación:
   🎯 Flujo: HomeController.addComunication() + ComunicationsController.addComunication()
    ''');

    hc.addComunication(notification.datos);
    cc.addComunication(notification.datos);

    if (Get.isRegistered<ActiveChatsController>()) {
      var activeChatsController = Get.find<ActiveChatsController>();
      logger.i('''
🔄 [COMUNICACIÓN REGULAR] Refrescando lista de chats activos
   🎯 Flujo: ActiveChatsController.refreshActiveChats()
      ''');
      activeChatsController.refreshActiveChats();
    }
  } else {
    logger.w('''
⚠️ [COMUNICACIÓN REGULAR] Tab no procesado: ${notification.tab}
    ''');
  }
}

void _handlePersonalNotification(OSNotificationWillDisplayEvent event) {
  logger.i('''
🔔 [FOREGROUND PERSONAL] Procesando notificación en primer plano:
   📧 ID: ${event.notification.notificationId}
   🎯 Flujo: OneSignal foreground → _handlePersonalNotification()
    ''');

  var map = _decryptNotificationData(
    event.notification.additionalData!["abc"],
    event.notification.additionalData!["iv"],
    GlobalMemory.to.institution.idinstitucion,
  );

  var notification =
      NotificationResponseModel.fromJson(map["notificacion_encriptada"]);

  logger.i('''
📋 [FOREGROUND PERSONAL] Datos desencriptados:
   🔒 Bidireccional: ${notification.comunicacionBidireccional}
   👤 ID Persona Estudiante: ${notification.idpersonaEstudiante}
   📂 Datos tipo: ${notification.datos.runtimeType}
    ''');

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
          notificationStudentId =
              int.tryParse(notification.idpersonaEstudiante.toString());
        } else if (notification.idpersonaEstudiante is int) {
          notificationStudentId = notification.idpersonaEstudiante as int;
        }

        if (notificationStudentId != null) {
          isSameStudent = pccc.idPersonaEstudiante == notificationStudentId;
        }
      }

      if (isSameCommunication && isSameStudent) {
        PersonalComunication personalComunication = notification.datos;
        logger.i('''
🔥 [FOREGROUND PERSONAL - CHAT] ✅ Mensaje agregado en tiempo real:
   📧 Encabezado ID: ${pccc.comunication.idEncabezado}
   👤 Estudiante ID: ${notification.idpersonaEstudiante ?? "Sin especificar"}
   💬 Mensaje: "${personalComunication.respuestas?[0].comentario ?? "Sin contenido"}"
   🎯 Flujo: OneSignal foreground → PersonalComunicationChatController.encolarResponse()
        ''');

        var respuesta = personalComunication.respuestas![0];
        pccc.encolarResponse(respuesta);
      } else {
        logger.w('''
⚠️ [FOREGROUND PERSONAL - CHAT] Mensaje ignorado:
   📧 Comunicación coincide: $isSameCommunication
   👤 Estudiante coincide: $isSameStudent
   🚫 Razón: No coincide con chat activo actual
        ''');
      }
    }
  } else {
    // Manejar notificaciones regulares para docentes
    logger.i('''
📢 [FOREGROUND PERSONAL - REGULAR] Comunicación no bidireccional:
   📋 Tipo: Anuncio/comunicación regular
   🎯 Flujo: OneSignal foreground → ComunicationsController.addComunication()
    ''');

    if (Get.isRegistered<ComunicationsController>()) {
      var cc = Get.find<ComunicationsController>();
      cc.addComunication(notification.datos);
      logger.i('''
� [FOREGROUND PERSONAL - REGULAR] ✅ Comunicación agregada al controlador
      ''');
    }
  }

  // Refrescar la lista de chats activos para docentes
  if (Get.isRegistered<ActiveChatsController>()) {
    var activeChatsController = Get.find<ActiveChatsController>();
    logger.i('''
� [FOREGROUND PERSONAL] Refrescando lista de chats activos:
   🎯 Flujo: ActiveChatsController.refreshActiveChats()
    ''');
    activeChatsController.refreshActiveChats();
  }
}

/// Desencripta los datos de notificación usando AES-CBC
///
/// [encripted] datos encriptados en base64
/// [ivApi] vector de inicialización para desencriptación
/// [idInstitution] ID de institución para generar clave única
/// Resultado: Map con datos desencriptados de la notificación
Map<String, dynamic> _decryptNotificationData(
    String encripted, String ivApi, int idInstitution) {
  // FIX: Generar clave única por institución para mayor seguridad
  var llave1 = "\$\$elize_es_el_camino\$\$$idInstitution";
  var mykey = llave1 + "1234567890".substring(0, 32 - llave1.length);

  logger.d('''
🔐 [DESENCRIPTACIÓN] Procesando datos de notificación:
   🔑 Longitud clave: ${mykey.length}
   🎯 ID Institución: $idInstitution
   📋 IV: $ivApi
    ''');

  final key = aes.Key.fromUtf8(mykey);
  final iv = aes.IV.fromUtf8(ivApi);
  final encrypter =
      aes.Encrypter(aes.AES(key, mode: aes.AESMode.cbc, padding: 'PKCS7'));

  final decrypted = encrypter.decrypt64(encripted, iv: iv);
  var map = json.decode(decrypted);

  logger.d('''
✅ [DESENCRIPTACIÓN] Datos desencriptados exitosamente:
   📊 Claves encontradas: ${map.keys.toList()}
    ''');

  return map;
}

/// Configura el ID del dispositivo en OneSignal y lo almacena en memoria global
///
/// Resultado: Establece el deviceId en GlobalMemory para identificación del dispositivo
Future<void> setDeviceId() async {
  logger.i('''
🔧 [CONFIGURACIÓN] Configurando Device ID:
   🎯 Flujo: OneSignal.User.pushSubscription.id → GlobalMemory.to.deviceId
    ''');

  await 2.delay();
  final deviceState = OneSignal.User.pushSubscription.id;
  if (deviceState == null || deviceState.isEmpty) {
    logger.w('''
⚠️ [CONFIGURACIÓN] Device ID no disponible:
   📱 Estado: ${deviceState ?? "null"}
    ''');
    return;
  }

  logger.i('''
✅ [CONFIGURACIÓN] Device ID configurado exitosamente:
   📱 Device ID: $deviceState
   💾 Almacenado en: GlobalMemory.to.userIdDevice
    ''');

  GlobalMemory.to.userIdDevice = deviceState;
}

/// Obtiene el ID de comunicación de forma segura según el tipo de objeto
/// 
/// [comunicationData] Objeto de comunicación (Comunication o PersonalComunication)
/// 
/// Returns: String con el ID de la comunicación o "Sin ID" si no se puede obtener
String _getCommunicationId(dynamic comunicationData) {
  if (comunicationData == null) return "Sin datos";
  
  // Para PersonalComunication (docentes/personal)
  if (comunicationData is PersonalComunication) {
    return comunicationData.idEncabezado?.toString() ?? "Sin idEncabezado";
  }
  // Para Comunication (representantes/estudiantes) 
  else if (comunicationData is Comunication) {
    return comunicationData.id?.toString() ?? "Sin id";
  }
  // Para otros tipos
  else {
    return "Tipo desconocido: ${comunicationData.runtimeType}";
  }
}
