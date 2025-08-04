import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/notification_response_model.dart';
import 'package:elize/app/modules/personal/personal-comunication-detail/controllers/personal_comunication_detail_controller.dart';
import 'package:elize/app/modules/personal/personal-comunication/controllers/personal_comunication_controller.dart';
import 'package:elize/app/modules/representative/comunications-chat/controllers/comunication_chat_controller.dart';
import 'package:elize/app/modules/representative/comunications-detail/controllers/comunication_detail_controller.dart';
import 'package:logger/logger.dart';
import 'package:elize/app/modules/personal/personal-comunication-chat/controllers/personal_comunication_chat_controller.dart';
import 'package:elize/app/modules/personal/individual-chats-list/controllers/individual_chats_controller.dart';
import 'package:elize/app/modules/personal/personal-classroom/controllers/personal_classroom_controller.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/representative/home/controllers/home_controller.dart';
import 'package:elize/app/modules/utils/const_personal.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';

// import 'package:pull_to_refresh/pull_to_refresh.dart';
Logger logger = Logger();

class DashboardController extends GetxController {
  final selectedIndex = 0.obs;
  late ModulesResponse modules;
  late List<Module> modulesMain;
  final periodSelected = "0".obs;
  final idModuleSelected = 0.obs;
  Representado? representativeSelected;

  // List<String> periodos = [];
  // late List<Representado> representativesActives;
  // DatosPersonal? personal;
  // Module? collecting;

// profile

  @override
  void onInit() async {
    modules = Get.arguments;
    if (GlobalMemory.to.isStudent) {
      representativeSelected = modules.representados!.first;
    } else if (!GlobalMemory.to.isPersonal) {
      representativeSelected = modules.representados!.firstWhere(
        (element) => element.idpersonaEstudiante == modules.idpersonaEstudiante,
      );
      // periodos.add(
      //   representativeSelected!.periodo,
      // );
    } else {
      // personal = GlobalMemory.to.periodSelected;
    }
    modulesMain =
        modules.modulos.where((element) => element.menuMovil).toList();
    idModuleSelected.value = modulesMain.first.id;
    super.onInit();
  }

  @override
  void onReady() {
    // GlobalMemory.to.streamController.sink.add(true);
    // 2.5.delay(() => checkNotification());

    // FIX: Procesar notificación pendiente cuando dashboard esté listo
    if (GlobalMemory.to.dataNotification != null) {
      logger.i('''
        🔔 [DASHBOARD LISTO] Procesando notificación pendiente de app cerrada:
        📱 Estado: Dashboard inicializado correctamente
        🎯 Flujo: App cerrada → OneSignal guardó notificación → Dashboard la procesa ahora
        📋 Tipo: ${GlobalMemory.to.dataNotification!.comunicacionBidireccional ? "Chat" : "Comunicación"}
        🗂️ Tab: ${GlobalMemory.to.dataNotification!.tab}
      ''');

      if (GlobalMemory.to.dataNotification!.tab == Tab.comunicacion) {
        logger.i('''
          🚀 [DASHBOARD] Navegando a comunicación desde notificación pendiente:
          🎯 Flujo: Dashboard.onReady() → goToComunicationFromNotification()
          💬 Es chat: ${GlobalMemory.to.dataNotification!.comunicacionBidireccional}
        ''');

        NotificationResponseModel notification =
            GlobalMemory.to.dataNotification!;

        goToComunicationFromNotification(
          c: notification.datos,
          tab: notification.tab,
          idAccessType: notification.idAccessType,
          idPersonaRepresentante: notification.idpersonaRepresentante,
          idPersonaEstudiante: notification.idpersonaEstudiante,
          idpersona: notification.idpersona,
          idRol: notification.idRol,
          gotoChat: notification.comunicacionBidireccional,
          nombreChatPartner: notification.nombreChatPartner ?? "",
        );

        // remove notification
        GlobalMemory.to.dataNotification = null;
      } else {
        logger.w('''
          ⚠️ [DASHBOARD] Tab de notificación pendiente no es comunicación:
          🗂️ Tab recibido: ${GlobalMemory.to.dataNotification!.tab}
          🚫 No se procesará automáticamente
        ''');
      }
    } else {
      logger.i('''
        ✅ [DASHBOARD LISTO] No hay notificaciones pendientes
        📱 Estado: Inicialización normal de dashboard
      ''');
    }

    super.onReady();
  }

  /// Abre una comunicación desde una notificación - REFACTORIZADA
  ///
  /// [tab] El tab de la notificación (comunicacion o chat)
  /// [idRepresentante] El id del representante (antes era idRepresentative)
  /// [idPersonaEstudiante] El id del estudiante
  /// [idpersona] El id de la persona
  /// [idRol] El id del rol
  /// [idAccessType] El id del tipo de acceso
  /// [gotoChat] Indica si se debe navegar al chat
  goToComunicationFromNotification({
    required dynamic c, // comunicacion que puede ser personal o representante
    required Tab tab,
    required int? idPersonaRepresentante,
    required int? idPersonaEstudiante,
    required int? idpersona,
    required int? idRol,
    required int idAccessType,
    required String? nombreChatPartner,
    bool gotoChat = false,
  }) async {
    GlobalMemory memoriaGlobal = GlobalMemory.to;

    bool esPersonal = memoriaGlobal.isPersonal;
    bool esEstudiante = memoriaGlobal.isStudent;
    bool esRepresentante = !esPersonal && !esEstudiante;

    // 👥 ES REPRESENTANTE?
    if (esRepresentante) {
      await _handleRepresentativeNotification(
        c: c,
        gotoChat: gotoChat,
        idPersonaEstudiante: idPersonaEstudiante,
        memoriaGlobal: memoriaGlobal,
      );
    }

    // 👨‍🏫 ES PERSONAL?
    else if (esPersonal) {
      await _handlePersonalNotification(
        c: c,
        gotoChat: gotoChat,
        idAccessType: idAccessType,
        idPersonaEstudiante: idPersonaEstudiante,
        idPersonaRepresentante: idPersonaRepresentante,
        nombreChatPartner: nombreChatPartner,
      );
    }
    // 🎓 ES ESTUDIANTE?
    else if (esEstudiante) {
      _handleStudentNotification(c: c, gotoChat: gotoChat);
    }

    // Limpiar notificación procesada
    GlobalMemory.to.dataNotification = null;
  }

  /// Maneja notificaciones para representantes
  Future<void> _handleRepresentativeNotification({
    required dynamic c,
    required bool gotoChat,
    required int? idPersonaEstudiante,
    required GlobalMemory memoriaGlobal,
  }) async {
    int? idEstudianteSeleccionado = memoriaGlobal.haveIdRepresentative();
    int? idEstudianteNotificacion = idPersonaEstudiante;

    // Es un estudiante diferente al seleccionado?
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (idEstudianteNotificacion != idEstudianteSeleccionado) {
        await _changeRepresentativeStudent(
            c, gotoChat, idEstudianteNotificacion!, memoriaGlobal);
        return; // Salir después del cambio
      }
    });

    // mismo estudiante, continuar...
    if (gotoChat) {
      // ESTÁ ABIERTO EL CHAT? (controlador activo)
      final chatAbierto = Get.isRegistered<ComunicationChatController>();

      if (chatAbierto) {
        final chatController = Get.find<ComunicationChatController>();
        final mismoChat =
            chatController.comunication.id == (c as Comunication).id;

        if (mismoChat) {
          // es el mismo chat abierto
          logger.i('[DASHBOARD] Chat ya abierto para la misma comunicación');
          return;
        } else {
          try {
            await chatController.updateComunication(c);
            return;
          } catch (e) {
            logger.e('❌ [DASHBOARD] Error actualizando chat: $e');
            logger.w('[DASHBOARD] Fallback: cerrando chat para abrir nuevo');
            Get.back();
          }
          await Future.delayed(const Duration(milliseconds: 500));
        }
      }

      Get.find<ComunicationsController>()
          .onTapComunication(comunication: c, goTochat: gotoChat);
    } else {
      final comuAbierta = Get.isRegistered<ComunicationDetailController>();

      if (comuAbierta) {
        final detailController = Get.find<ComunicationDetailController>();
        final mismaComunicacion = detailController.comunication.id == c.id;

        if (mismaComunicacion) {
          logger.i('[DASHBOARD] Comunicación ya abierta. No hacer nada.');
          return;
        } else {
          logger.i('[DASHBOARD] Cerrando comunicación actual para abrir nueva');
          Get.back();
          await Future.delayed(const Duration(milliseconds: 500));
        }
      }

      // EJECUTAR onTapComunication con variables necesarias
      Get.find<ComunicationsController>()
          .onTapComunication(comunication: c, goTochat: gotoChat);
    }
  }

  /// Maneja notificaciones para personal/docentes
  Future<void> _handlePersonalNotification({
    required dynamic c,
    required bool gotoChat,
    required int idAccessType,
    required int? idPersonaEstudiante,
    required int? idPersonaRepresentante,
    required String? nombreChatPartner,
  }) async {
    if (c is! PersonalComunication) {
      logger.e(
          '❌ [DASHBOARD] Tipo de comunicación incorrecto para detalle de comunicación');
      showSnackBar(
          "Aún no está habilitado el cambio de usuario a representante.. ¡Espéralo!",
          type: TypeSnackBar.info);
      return;
    }

    // ES EL MISMO TIPO DE ACCESO?
    if (GlobalMemory.to.accessType.idtipoAcceso != idAccessType) {
      // TODO: Implementar cambio de tipo de acceso si es necesario
      logger.w(' [DASHBOARD] Tipo de acceso diferente');
      showSnackBar(
          "Aún no está habilitado el cambio automático de tipo de acceso del personal.. ¡Espéralo!",
          type: TypeSnackBar.info);
      return;
    }

    if (Get.focusScope != null) {
      Get.focusScope!.unfocus();
    }

    final pcc = Get.find<PersonalComunicationController>();
    PersonalComunication updatedComunication = c;
    int index = -1;

    // ES UN CHAT?
    if (gotoChat) {
      // Solo puede estar entre las comunicaciones del representante.
      index = pcc.comunicationsRepre.indexWhere((comunication) =>
          comunication.idEncabezado == updatedComunication.idEncabezado);
      // Busca entre las comunicaciones y lo actualiza con el índice
      updatedComunication = pcc.comunicationsRepre[index];

      // ESTÁ ABIERTO EL CHAT? (controlador activo)
      if (Get.isRegistered<PersonalComunicationChatController>()) {
        final chatController = Get.find<PersonalComunicationChatController>();

        final comunicacionDelChat = chatController.comunication;

        final esLaMismaComunicacion = comunicacionDelChat.idEncabezado ==
            updatedComunication.idEncabezado;

        // comparar el id del estudiante del chat abierto con el de la notificación
        final esElMismoEstudiante =
            chatController.idPersonaEstudiante == idPersonaEstudiante;

        // Es el mismo chat, porque: es la misma comunicación y el mismo estudiante
        final mismoChat = esLaMismaComunicacion && esElMismoEstudiante;

        // Es el mismo chat abierto?
        if (mismoChat) {
          logger.i(
              '[DASHBOARD] Chat ya está abierto para la misma comunicación - no hacer nada');
          return; // No hacer nada
        }

        // 🔄 REEMPLAZAR VISTA ACTUAL POR LA NUEVA
        logger.i('[DASHBOARD] Actualizando chat actual para abrir nuevo chat');

        chatController.updateComunication(ComunicationChatData(
          comunicacion: c,
          idPersonaEstudiante: idPersonaEstudiante ?? 0,
          idPersonaRepresentante: idPersonaRepresentante ?? 0,
          nombreChatPartner: nombreChatPartner ?? "",
        ));
        return;
      }

      // ABRIR EL CHAT NORMALMENTE
      _openPersonalChat(c, idPersonaEstudiante, idPersonaRepresentante, null);
    } else {
      final vieneDePersonal = c.vieneDePersonal == 1;

      if (vieneDePersonal) {
        index = pcc.comunicationsPerso.indexWhere(
            (comunicacion) => comunicacion.idEncabezado == c.idEncabezado);
        updatedComunication = pcc.comunicationsPerso[index];
      } else {
        index = pcc.comunicationsRepre.indexWhere(
            (comunicacion) => comunicacion.idEncabezado == c.idEncabezado);
        updatedComunication = pcc.comunicationsRepre[index];
      }

      final controladorDeDetalleAbierto =
          Get.isRegistered<PersonalComunicationDetailController>();

      final vistaDeChatsIndividualesAbierta =
          Get.isRegistered<IndividualChatsController>();

      final hayComunicacionAbierta =
          controladorDeDetalleAbierto && !vistaDeChatsIndividualesAbierta;

      if (hayComunicacionAbierta) {
        final detailController =
            Get.find<PersonalComunicationDetailController>();
        final mismaComunicacion =
            detailController.comunication.idEncabezado == c.idEncabezado;

        // Si es la misma comunicación
        if (mismaComunicacion) {
          logger.i('[DASHBOARD] Comunicación ya abierta. No hacer nada.');
          return;
        } else {
          // 🔄 ACTUALIZAR DETALLE EN LUGAR DE CERRAR + REABRIR
          logger.i('[DASHBOARD] Actualizando detalle con nueva comunicación');

          try {
            // Usar la comunicación de la notificación directamente
            await detailController.updateComunication(
              c, // Usar siempre la comunicación de la notificación
              newIsPersonal: vieneDePersonal,
            );

            logger.i('✅ [DASHBOARD] Detalle actualizado exitosamente');
            return; // ✅ Actualización exitosa - no navegar
          } catch (e) {
            logger.e('❌ [DASHBOARD] Error actualizando detalle: $e');

            // Fallback: usar navegación tradicional si falla la actualización
            logger.w('[DASHBOARD] Fallback: cerrando detalle para abrir nuevo');
            Get.back();
            await Future.delayed(const Duration(milliseconds: 500));
          }
        }
      }

// La navegación normal continúa solo si no se pudo actualizar
      SchedulerBinding.instance.addPostFrameCallback((_) {
        // Navegar al detalle de comunicación
        Get.toNamed(Routes.personalComunicationDetail, arguments: {
          "comunication":
              c, // ✅ Usar siempre la comunicación de la notificación
          "isPersonal": vieneDePersonal,
        });
      });
    }
  }

  /// Maneja notificaciones para estudiantes
  void _handleStudentNotification({
    required dynamic c,
    required bool gotoChat,
  }) {
    // 💬 ES UN CHAT? (bidireccional?)
    if (gotoChat) {
      // 🚫 NO HACER NADA (estudiantes no pueden abrir chats)
      logger.i(
          '🎓 [DASHBOARD] Los estudiantes no pueden abrir chats desde notificaciones');
      showSnackBar("Los estudiantes aún no pueden acceder a chats",
          type: TypeSnackBar.info);
      return;
    }

    // 🚀 EJECUTAR onTapComunication con variables necesarias
    Get.find<ComunicationsController>()
        .onTapComunication(comunication: c, goTochat: gotoChat);
  }

  /// Cambia el estudiante representado y navega a la comunicación
  Future<void> _changeRepresentativeStudent(
    dynamic c,
    bool gotoChat,
    int idEstudianteNotificacion,
    GlobalMemory memoriaGlobal,
  ) async {
    final listaDeEstudiantes = memoriaGlobal.representatives!;

    var estudianteObjetivo = listaDeEstudiantes.firstWhere((estudiante) =>
        estudiante.idpersonaEstudiante == idEstudianteNotificacion);

    try {
      var response = await fetchInitialData(
        idpersonaEstudiante: estudianteObjetivo.idpersonaEstudiante,
        idperiodo: estudianteObjetivo.idperiodo,
        idinstitucion: memoriaGlobal.institution.idinstitucion,
        idpersona: memoriaGlobal.institution.idpersona,
        idtipoAcceso: memoriaGlobal.accessType.idtipoAcceso,
        tipoAcceso: memoriaGlobal.accessType.tipoAcceso,
        serie: memoriaGlobal.userIdDevice ?? "",
        indexRol: null,
      );

      if (response.ok) {
        if (response.recuperacion) {
          return Get.offAndToNamed(Routes.confirmPassword);
        }

        // Guardar datos temporalmente
        final tempComunication = c;
        final tempGotoChat = gotoChat;

        SchedulerBinding.instance.addPostFrameCallback((_) async {
          try {
            // 🔄 REALIZAR EL CAMBIO DE ESTUDIANTE SELECCIONADO
            Get.offAllNamed(Routes.dashboard, arguments: response);

            // Refrescar HomeController
            if (Get.isRegistered<HomeController>()) {
              await Get.find<HomeController>().onRefreshData();
            }

            final comunicationsController = Get.find<ComunicationsController>();

            // 📋 ACTUALIZAR LA LISTA DE COMUNICACIONES
            await comunicationsController.fetchComunications();

            SchedulerBinding.instance.addPostFrameCallback((_) {
              // Navegar a la comunicación con los datos actualizados
              comunicationsController.onTapComunication(
                comunication: tempComunication,
                goTochat: tempGotoChat,
              );
            });

            return;
          } catch (e) {
            logger.e('Error al navegar después del cambio de representado: $e');
            showSnackBar('Error al abrir la comunicación',
                type: TypeSnackBar.error);
          }
        });
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      logger.e('Error al cargar los módulos: $e\nStack trace -> $s');
      showSnackBar("Error al cargar los módulos", type: TypeSnackBar.error);
      saveError(
        action: "get",
        error: e.toString(),
        stackTrace: s.toString(),
        proceso:
            "goToComunicationFromNotification getModules change representante dashboard",
        token: modules.token,
      );
    }
  }

  /// Abre un chat personal con validaciones
  Future<void> _openPersonalChat(
    PersonalComunication comunicacion,
    int? idPersonaEstudiante,
    int? idPersonaRepresentante,
    String? nombreChatPartner,
  ) async {
    if (idPersonaEstudiante == null || idPersonaEstudiante == 0) {
      logger.e('❌ [DASHBOARD] No se pudo extraer idPersonaEstudiante válido');
      showSnackBar("Ocurrió un error redirigiendo al chat.",
          type: TypeSnackBar.error);
      return;
    }

    if (idPersonaRepresentante == null || idPersonaRepresentante == 0) {
      logger
          .e('❌ [DASHBOARD] No se pudo extraer idPersonaRepresentante válido');
      showSnackBar("Ocurrió un error redirigiendo al chat.",
          type: TypeSnackBar.error);
      return;
    }

    // if (esEnviada) {
    //   nombreChatPartner = comunicacion.receptor ?? "Comunicación";
    // } else {
    //   nombreChatPartner = comunicacion.emisor ?? "Comunicación";
    // }

    // Crear datos para el chat
    final chatData = ComunicationChatData(
      comunicacion: comunicacion,
      idPersonaEstudiante: idPersonaEstudiante,
      idPersonaRepresentante: idPersonaRepresentante,
      nombreChatPartner: nombreChatPartner,
    );

    logger.i(
        '✅ [DASHBOARD] Navegando a chat personal - idPersonaEstudiante: $idPersonaEstudiante');
    // Navegar al chat
    SchedulerBinding.instance.addPostFrameCallback((_) {
      Get.toNamed(Routes.personalComunicationChat, arguments: chatData);
    });
  }

  // void onItemTapped(Module m) {
  //   // selectedIndex.value = index;
  //   selectedIndex.value = modules.modulos .indexWhere((element) => element.id == m.id);
  // }

  void onItemTappedDrawer(Module m) {
    // print(m.id);
    if (GlobalMemory.to.isPersonal) {
      if (m.id == idClassroom) {
        Get.find<PersonalClassRoomController>().getData();
      }
    }
    // aqui hacer peticiones si el el periodo selected
    idModuleSelected.value = m.id;
    selectedIndex.value =
        modulesMain.indexWhere((element) => element.id == m.id);
  }

  void onTapCardChangeRepresentativeRole(
      {required int index, int? indexPeriod}) async {
    // si me envian el index del periodo quiere decir que estoy mostrando los roles osea estoy en personal
    // GlobalMemory.to.representativeSelected = index;
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }

      if (GlobalMemory.to.isPersonal) {
        // if (GlobalMemory.to.periodSelected.roles[index].rol != "DOCENTE") {
        //   return showSnackBar("Tipo de acceso temporalmente deshabilitado", type: TypeSnackBar.warning);
        // }
        GlobalMemory.to.rolSelectedIndex = index;
      }

      var response = await fetchInitialData(
        idinstitucion: GlobalMemory.to.institution.idinstitucion,
        idperiodo: GlobalMemory.to.isPersonal
            ? GlobalMemory.to.periods[indexPeriod!].idperiodo
            : GlobalMemory.to.representatives![index].idperiodo,
        idpersona: GlobalMemory.to.institution.idpersona,
        idpersonaEstudiante: GlobalMemory.to.isPersonal
            ? null
            : GlobalMemory.to.representatives![index].idpersonaEstudiante,
        indexRol: index,
        indexPeriod: indexPeriod,
        idtipoAcceso: GlobalMemory.to.accessType.idtipoAcceso,
        tipoAcceso: GlobalMemory.to.accessType.tipoAcceso,
        // plataforma: "MÓVIL",
        serie: GlobalMemory.to.userIdDevice ?? "",
      );

      // matar todos los controladores de scrroll del la pagina de tareas y comunicaciones
      // Get.find<ComunicationsController>().scrollController.dispose();
      // Get.find<ComunicationsController>().scrollController2.dispose();

      // Get.find<TaskController>().scrollController.dispose();
      // Get.find<TaskController>().scrollController2.dispose();

      // Get.offAllNamed(Routes.dashboard, arguments: modules,
      // // bindingCallback

      // );
      // volver a cargar dashboard con nuevos modulos
      if (response.ok) {
        // GlobalMemory.to.accessType.representatives = response.representados;
        // await GlobalMemory.to.saveModulesFromRepresentative(
        //     modules: response,
        //     id: representativesActives[index].idpersonaEstudiante);
        // si tengo indexPeriod quiere decir que estoy en personal
        // eliminar la data de partialCurse del box
        var box = GlobalMemory.to.box;
        box.remove('partialCurse');
        Get.offAllNamed(Routes.dashboard, arguments: response)!.then((_) {
          // Refrescar HomeController después del cambio de representado para actualizar actividades pendientes
          SchedulerBinding.instance.addPostFrameCallback((_) {
            if (Get.isRegistered<HomeController>()) {
              Get.find<HomeController>().onRefreshData();
            }
          });
        });
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
      }
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "onTapCardChangeRepresentativeRole ¿¿getModules?? dashboard",
          token: modules.token);
    }
  }

  // void onTapCahngePeriod(int index) {
  //   periodSelected.value = periodos[index];
  // }

  void logOut() {
    GlobalMemory.to.box.erase();
    Get.offAllNamed(Routes.login);
  }
}
