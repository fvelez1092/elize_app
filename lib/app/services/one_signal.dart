import 'dart:convert';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/data/models/global/notification_response_model.dart';
import 'package:elize/app/data/models/student/comunications/student_comunications_response_model.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/modules/active-chats/controllers/active_chats_controller.dart';
import 'package:elize/app/modules/personal/personal-comunication/controllers/personal_comunication_controller.dart';
import 'package:elize/app/modules/representative/comunications-chat/controllers/comunication_chat_controller.dart';
import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/personal/personal-comunication-chat/controllers/personal_comunication_chat_controller.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/representative/home/controllers/home_controller.dart';
import 'package:elize/app/modules/student/comunications/controllers/student_comunications_controller.dart';
import 'package:elize/app/modules/student/home-student/controllers/student_home_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:encrypt/encrypt.dart' as aes;
import 'package:flutter/foundation.dart' show kReleaseMode, kDebugMode;
import 'package:get/get.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:elize/app/helpers/logger_profile.dart';

final logger = getLogger('OneSignalService');

Future<void> inicializeOneSignal(String apiKey) async {
  try {
    if (!kReleaseMode) {
      OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
    }

    OneSignal.initialize(apiKey);

    await Future.delayed(Duration(milliseconds: 500));

    // Ahora configurar los listeners
    _setupNotificationClickListener();
    _setupForegroundNotificationListener();
    _setupInAppMessageListener();

    await OneSignal.Notifications.requestPermission(true);

    if (GetPlatform.isIOS) {
      OneSignal.User.pushSubscription.optIn();
    }

  } catch (e, s) {
    logger.e('''
      ❌ ERROR INICIALIZANDO ONESIGNAL:
      • Error: $e
      • Stack: $s
    ''');
  }
}

/// Se ejecuta cuando se hace click en una notificacion
/// Desencripta los datos de la notificación y los guarda en GlobalMemory.to.dataNotification
/// Determina si debe abrir un chat o comunicación, y navega
void _setupNotificationClickListener() {
  try {
    OneSignal.Notifications.addClickListener((event) async {
      try {
        // Validar datos básicos antes de procesar
        if (event.notification.additionalData == null ||
            event.notification.additionalData!["abc"] == null ||
            event.notification.additionalData!["iv"] == null) {
          return;
        }

        // Se asegura que las instituciones esten cargadas
        GlobalMemory.to.haveInstitutions();

        // Se asegura que una institución esté seleccionada
        int? intitutionSelected = GlobalMemory.to.haveInstitutionSelected();

        if (intitutionSelected == null) {
          Get.offAllNamed(Routes.splash);
          return;
        }

        // Se desencriptan los datos de la notificación
        var map = _decryptNotificationData(
          event.notification.additionalData!["abc"],
          event.notification.additionalData!["iv"],
          GlobalMemory.to.institution.idinstitucion,
        );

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
        // Guardar notificación SIEMPRE para app cerrada
        GlobalMemory.to.dataNotification = notification;

        logger.w("La notificacion desencriptada: ${notification.toString()}");

        if (Get.isRegistered<DashboardController>()) {
          if (GlobalMemory.to.dataNotification!.tab == Tab.comunicacion) {
            bool isChat = notification.comunicacionBidireccional;

            Get.find<DashboardController>().goToComunicationFromNotification(
              c: notification.datos,
              tab: notification.tab,
              idAccessType: notification.idAccessType,
              idPersonaRepresentante: notification.idpersonaRepresentante,
              idPersonaEstudiante: notification.idpersonaEstudiante,
              idpersona: notification.idpersona,
              idRol: notification.idRol,
              gotoChat: isChat,
            );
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

/// Se ejecuta cuando la app está en primer plano (visible)
/// Actualiza la interfaz en tiempo real
/// Agrega nuevos mensajes en chats
/// Refresca listas de comunicaciones
/// Previene duplicación de mensajes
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
      } else if(Get.isRegistered<StudentHomeController>()) {
        _handleStudentNotification(event);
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

/// Maneja mensajes dentro de la app
/// Actualmente vacío
void _setupInAppMessageListener() {
  OneSignal.InAppMessages.addClickListener((action) {
    // InApp message click handler
  });
}

void _handleRepresentativeNotification(OSNotificationWillDisplayEvent event) {
  if (GlobalMemory.to.isPersonal == true) {
    return;
  }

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
      🔥 [TIEMPO REAL - REPRESENTANTE ONLY] Procesando comunicación bidireccional:
      • Tipo datos: ${notification.datos.runtimeType}
      • ID Comunicación: ${_getCommunicationId(notification.datos)}
      • ⚠️ IMPORTANTE: Este método SOLO procesa representantes para evitar duplicación
    ''');

  // FIX ANTI-DUPLICACIÓN: SOLO verificar si es un chat de representantes/estudiantes
  // NO procesar personal aquí para evitar duplicación con _handlePersonalNotification
  if (Get.isRegistered<ComunicationChatController>()) {
    var cc = Get.find<ComunicationChatController>();

    // Solo procesar si los datos son del tipo Comunication (representantes)
    if (notification.datos is Comunication) {
      Comunication comunication = notification.datos;

      if (cc.comunication.id == notification.datos.id) {
        // ✅ PROTECCIÓN ANTI-DUPLICACIÓN PARA REPRESENTANTES: Verificar que el mensaje no esté ya presente
        final mensajeId = comunication.respuestas?[0].id;
        final mensajeComentario = comunication.respuestas?[0].comentario;

        final mensajeExistente = cc.respuestas
            .any((r) => r.id == mensajeId && r.comentario == mensajeComentario);

        // ✅ PROTECCIÓN ADICIONAL: No procesar mensajes enviados por el propio usuario
        final respuestaDocenteValue =
            comunication.respuestas?[0].respuestaDocente;
        final esmiMensaje =
            respuestaDocenteValue == false; // false = mensaje del representante

        final idEstudianteNotificacion = notification.idpersonaEstudiante;
        final idEstudianteSeleccionado =
            dashboardController.representativeSelected?.idpersonaEstudiante;

        final esElMismoEstudiante =
            idEstudianteNotificacion == idEstudianteSeleccionado;

        if (!mensajeExistente && !esmiMensaje && esElMismoEstudiante) {
          logger.i('''
            🔥 [CHAT EN TIEMPO REAL - REPRESENTANTE] ✅ MENSAJE AGREGADO:
            📧 Comunicación ID: ${cc.comunication.id}
            👤 Emisor: ${comunication.respuestas?[0].nombres ?? "Desconocido"}
            💬 Mensaje: "${mensajeComentario ?? "Sin contenido"}"
            🔍 DEBUG CRÍTICO - respuestaDocente: $respuestaDocenteValue (¿false=representante?)
            🔍 DEBUG CRÍTICO - esmiMensaje calculado: $esmiMensaje
            🎯 Flujo: OneSignal → _handleBidirectionalCommunication → ComunicationChatController.encolarResponse()
            🛡️ Protección: Verificado que no es duplicado Y no es mensaje propio
          ''');

          var respuesta = comunication.respuestas![0];
          cc.encolarResponse(respuesta);
        } else if (esmiMensaje) {
          logger.w('''
            ⚠️ [CHAT EN TIEMPO REAL - REPRESENTANTE] ✅ Mensaje IGNORADO (mensaje propio):
            📧 Mensaje enviado por el propio representante
            💬 Contenido: "$mensajeComentario"
            🛡️ Protección: No procesar mensajes propios - DUPLICACIÓN DE VISTA EVITADA
          ''');
        } else {
          logger.w('''
⚠️ [CHAT EN TIEMPO REAL - REPRESENTANTE] ✅ Mensaje IGNORADO por duplicación:
   📧 Mensaje ID: $mensajeId ya existe en el chat
   💬 Contenido: "$mensajeComentario"
   🛡️ Protección: Anti-duplicación activada - CUÁDRUPLE DUPLICACIÓN CORREGIDA
          ''');
        }
      } else {
        logger.w('''
⚠️ [CHAT EN TIEMPO REAL - REPRESENTANTE] Mensaje ignorado:
   📧 Chat actual: ${cc.comunication.id} vs Notificación: ${notification.datos.id}
        ''');
      }
    }
  }

  // FIX ANTI-DUPLICACIÓN: REMOVIDO procesamiento del personal de aquí
  // El personal se procesa EXCLUSIVAMENTE en _handlePersonalNotification
  // Esto elimina la duplicación de mensajes del personal

  if (notification.datos is PersonalComunication) {
    logger.i('''
📋 [ANTI-DUPLICACIÓN] Notificación del personal detectada:
   🚫 NO procesada aquí para evitar duplicación
   ✅ Será procesada en _handlePersonalNotification exclusivamente
   📧 ID: ${_getCommunicationId(notification.datos)}
    ''');
  }

  // ✅ FIX: Controlar refresh de chats activos para evitar múltiples procesamiento
  // REDUCIR la frecuencia de refresh para evitar sobrecarga del sistema
  if (Get.isRegistered<ActiveChatsController>() &&
      notification.datos is Comunication) {
    var activeChatsController = Get.find<ActiveChatsController>();
    logger.i('''
🔄 [CHATS ACTIVOS - REPRESENTANTE] Refrescando lista por mensaje en tiempo real
   🎯 Flujo: OneSignal → _handleBidirectionalCommunication → ActiveChatsController.refreshActiveChats()
   ⚠️ Nota: Refresh controlado para evitar sobrecarga
    ''');
    activeChatsController.refreshActiveChats();
  }
}

void _handleRegularCommunication(NotificationResponseModel notification) {
  logger.i('''
    📢 [COMUNICACIÓN REGULAR] Procesando notificación de notificación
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
      [COMUNICACIÓN REGULAR] ✅ Agregando comunicación:
      Flujo: HomeController.addComunication() + ComunicationsController.addComunication()
    ''');

    if (Get.isRegistered<HomeController>()) {
      hc.addComunication(notification.datos as Comunication);
    }

    if (Get.isRegistered<ComunicationsController>()) {
      cc.fetchComunications(isFirst: true);
      // cc.addComunication(notification.datos as Comunication);
    }

    if (Get.isRegistered<ActiveChatsController>()) {
      var activeChatsController = Get.find<ActiveChatsController>();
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

  // Solo procesar notificaciones del personal aquí
  if (notification.comunicacionBidireccional) {
    _handlePersonalBidirectionalCommunication(notification);
  } else {
    _handlePersonalRegularCommunication(notification);
  }
}

void _handlePersonalBidirectionalCommunication(
    NotificationResponseModel notification) {
  bool esPersonalComunication = notification.datos is PersonalComunication;
  bool controladorDeChatCargado =
      Get.isRegistered<PersonalComunicationChatController>();

  // Solo procesar si es una PersonalComunication (no Comunication de representantes)
  if (esPersonalComunication && controladorDeChatCargado) {
    var pccc = Get.find<PersonalComunicationChatController>();
    PersonalComunication personalComunication = notification.datos;

    // Validar que coincidan tanto comunicación como estudiante
    bool isSameCommunication =
        pccc.comunication.idEncabezado == personalComunication.idEncabezado;

    // Validar idPersonaEstudiante para evitar mensajes cruzados
    bool isSameStudent = true;
    // Por defecto true para no romper funcionamiento existente

    if (notification.idpersonaEstudiante != null &&
        pccc.idPersonaEstudiante > 0) {
      // Convertir a int de forma segura para evitar error de tipo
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
      // PROTECCIÓN ANTI-DUPLICACIÓN: Verificar que el mensaje no esté ya presente
      final mensajeId = personalComunication.respuestas?[0].id;
      final mensajeComentario = personalComunication.respuestas?[0].comentario;

      final mensajeExistente = pccc.respuestas
          .any((r) => r.id == mensajeId && r.comentario == mensajeComentario);

      // ✅ PROTECCIÓN ADICIONAL PERSONAL: No procesar mensajes enviados por el propio docente
      final respuestaDocentePersonalValue =
          personalComunication.respuestas?[0].respuestaDocente;
      final esMiMensajePersonal =
          respuestaDocentePersonalValue == true; // true = mensaje del docente

      if (!mensajeExistente && !esMiMensajePersonal) {
        logger.i('''
          🔥 [FOREGROUND PERSONAL - CHAT] ✅ Mensaje agregado en tiempo real:
          📧 Encabezado ID: ${pccc.comunication.idEncabezado}
          👤 Estudiante ID: ${notification.idpersonaEstudiante ?? "Sin especificar"}
          💬 Mensaje: "${mensajeComentario ?? "Sin contenido"}"
          🔍 DEBUG CRÍTICO - respuestaDocente: $respuestaDocentePersonalValue (¿true=docente?)
          🔍 DEBUG CRÍTICO - esMiMensajePersonal calculado: $esMiMensajePersonal
          🎯 Flujo: OneSignal foreground → PersonalComunicationChatController.encolarResponse()
          🛡️ Protección: Verificado que no es duplicado Y no es mensaje propio
          ''');

        var respuesta = personalComunication.respuestas![0];
        pccc.encolarResponse(respuesta);
      } else if (esMiMensajePersonal) {
        logger.w('''
          ⚠️ [FOREGROUND PERSONAL - CHAT] ✅ Mensaje IGNORADO (mensaje propio):
          📧 Mensaje enviado por el propio docente
          💬 Contenido: "$mensajeComentario"
          🛡️ Protección: No procesar mensajes propios - DUPLICACIÓN DE VISTA EVITADA
          ''');
      } else {
        logger.w('''
          ⚠️ [FOREGROUND PERSONAL - CHAT] ✅ Mensaje IGNORADO por duplicación:
          📧 Mensaje ID: $mensajeId ya existe en el chat
          💬 Contenido: "$mensajeComentario"
          🛡️ Protección: Anti-duplicación activada - PROBLEMA RESUELTO
          ''');
      }
    } else {
      logger.w('''
        ⚠️ [FOREGROUND PERSONAL - CHAT] Mensaje ignorado:
        📧 Comunicación coincide: $isSameCommunication
        👤 Estudiante coincide: $isSameStudent
        🚫 Razón: No coincide con chat activo actual
        ''');
    }
  }
}

void _handlePersonalRegularCommunication(
    NotificationResponseModel notification) {
  // FIX: Validar que realmente sea una notificación del personal
  bool esNotificacionPersonal = notification.datos is PersonalComunication;
  bool usuarioEsPersonal = GlobalMemory.to.isPersonal == true;

  logger.i('''
      📢 [FOREGROUND PERSONAL - REGULAR] Validando comunicación no bidireccional:
      📋 Tipo datos: ${notification.datos.runtimeType}
      👤 Es notificación personal: $esNotificacionPersonal
      🔍 Usuario es personal: $usuarioEsPersonal
      🎯 Debe procesar: ${esNotificacionPersonal && usuarioEsPersonal}
    ''');

  // ✅ SOLO procesar si cumple AMBAS condiciones
  if (esNotificacionPersonal &&
      usuarioEsPersonal &&
      Get.isRegistered<PersonalComunicationController>()) {
    var pcc = Get.find<PersonalComunicationController>();
    PersonalComunication com = notification.datos;

    pcc.addComunication(com);
  } else {
    logger.w('''
        🚫 [FOREGROUND PERSONAL - REGULAR] Notificación ignorada:
        📋 Razón: No cumple criterios para procesamiento del personal
        🔍 Es notificación personal: $esNotificacionPersonal
        👤 Usuario es personal: $usuarioEsPersonal
        🎯 Controlador registrado: ${Get.isRegistered<PersonalComunicationController>()}
        ✅ PROTECCIÓN: Evitado procesamiento incorrecto de notificación de representante
      ''');
  }

  // Refrescar la lista de chats activos para docentes
  if (Get.isRegistered<ActiveChatsController>()) {
    var activeChatsController = Get.find<ActiveChatsController>();
    logger.i('''
        🔄  [FOREGROUND PERSONAL] Refrescando lista de chats activos:
        🎯 Flujo: ActiveChatsController.refreshActiveChats()
      ''');
    activeChatsController.refreshActiveChats();
  }
}

void _handleStudentNotification(OSNotificationWillDisplayEvent event) {
    var map = _decryptNotificationData(
    event.notification.additionalData!["abc"],
    event.notification.additionalData!["iv"],
    GlobalMemory.to.institution.idinstitucion,
  );

  var notification =
      NotificationResponseModel.fromJson(map["notificacion_encriptada"]);

    // Solo procesar notificaciones del personal aquí
  if (notification.comunicacionBidireccional) {
      showSnackBar(
        "En esta versión el estudiante no puede abrir chats",
        type: TypeSnackBar.warning,
      );
    logger.i("El estudiante no puede manejar mensajes de chat");
  } else {
    _handleStudentRegularCommunication(notification);
  }
}

void _handleStudentRegularCommunication(NotificationResponseModel notification) {
  var hc = Get.find<StudentHomeController>();
  var cc = Get.find<StudentComunicationsController>();

  if (notification.tab == Tab.comunicacion) {

    if (Get.isRegistered<StudentHomeController>()) {
      hc.addComunication(notification.datos as StudentComunication);
    }

    if (Get.isRegistered<StudentComunicationsController>()) {
      cc.fetchComunications(isFirst: true);
    }
    
  } else {
    logger.w('''
⚠️ [COMUNICACIÓN REGULAR] Tab no procesado: ${notification.tab}
    ''');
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
