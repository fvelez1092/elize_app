import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/notification_response_model.dart';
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

  /// Abre una comunicación desde una notificación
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

    bool esRepresentante = 
    !memoriaGlobal.isPersonal && !GlobalMemory.to.isStudent;
    bool esPersonal = memoriaGlobal.isPersonal;

    if (esRepresentante) {
      int? idEstudianteSeleccionado = memoriaGlobal.haveIdRepresentative();
      int? idEstudianteNotificacion = idPersonaEstudiante;

      logger.w('''
           [DASHBOARD] Cambio de representado:
           Estudiante actual: $idEstudianteSeleccionado
           Estudiante notificación: $idEstudianteNotificacion
           ${idEstudianteNotificacion != idEstudianteSeleccionado? "Procesando cambio de representado" : "No es necesario cambiar representado"}
        ''');

      // si el estudiante de la notificacion es diferente al estudiante
      // representado actualmente, se debe cambiar el representado
      if (idEstudianteNotificacion != idEstudianteSeleccionado) {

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

            // Guardar temporalmente los datos de navegación
            final tempComunication = c;
            final tempGotoChat = gotoChat;

            // Navegar al dashboard y diferir la navegación a la comunicación
            Get.offAllNamed(Routes.dashboard, arguments: response)!.then((_) {
              // Usar SchedulerBinding para ejecutar después del próximo frame
              SchedulerBinding.instance.addPostFrameCallback((_) {
                try {
                  // Refrescar HomeController después del cambio de representado
                  // Esto asegura que las actividades pendientes se actualicen correctamente
                  if (Get.isRegistered<HomeController>()) {
                    Get.find<HomeController>().onRefreshData();
                  }
                  
                    Get.find<ComunicationsController>().onTapComunication(
                      comunication: tempComunication,
                      goTochat: tempGotoChat,
                    );
                  
                } catch (e) {
                  logger.e(
                      'Error al navegar a comunicación después del cambio de representado: $e');
                  showSnackBar('Error al abrir la comunicación',
                      type: TypeSnackBar.error);
                }
              });
            });
          } else {
            if (response.exit == true && GlobalMemory.to.isLogout == false) {
              logout(text: response.observacion);
            } else {
              showSnackBar(response.observacion, type: TypeSnackBar.warning);
            }
            return; // Salir si hay error al cambiar representado
          }
        } catch (e, s) {
          logger.e('''Error al cargar los módulos: $e
          Stack trace -> $s''');
          showSnackBar("Error al cargar los módulos", type: TypeSnackBar.error);
          saveError(
              action: "get",
              error: e.toString(),
              stackTrace: s.toString(),
              proceso:
                  "goToComunicationFromNotification getModules change representante dashboard",
              token: modules.token);
        }
        return; // Salir si hubo error al cambiar representado
      } else {
        // El estudiante ya es el correcto, procesar comunicación normalmente1
        logger.i('''
        ✅ [REPRESENTADO CORRECTO] No es necesario cambiar representado:
        📧 Estudiante actual: $idEstudianteSeleccionado
        📧 Estudiante notificación: $idPersonaEstudiante
        🎯 Procesando comunicación directamente
        ''');
      }

      Get.find<ComunicationsController>()
          .onTapComunication(comunication: c, goTochat: gotoChat);

      // remove notification
      GlobalMemory.to.dataNotification = null;
    } else if (esPersonal) {
      // primero tengo que validar si estoy en este mismo tipo de acceso, ya que actulmente solo me llegan notificacion para el repre o el student
      if (GlobalMemory.to.accessType.idtipoAcceso != idAccessType) {
        // Esta sección estaba comentada, pretendía manejar el caso cuando un personal/docente
        // recibía una notificación pero necesitaba cambiar su tipo de acceso para procesarla correctamente. Específicamente:
        // Cambiaba el tipo de acceso del personal al tipo requerido por la notificación
        // Recargaba los módulos con el nuevo tipo de acceso
        // Navegaba a la comunicación después de recargar
      } else {
        // Esta sección estaba comentada, pretendía manejar el caso cuando un personal/docente
        // recibía una notificación pero necesitaba cambiar su rol para procesarla correctamente:
        // Verificaba si el rol actual era diferente al requerido por la notificación
        // Recargaba los módulos con el nuevo rol
        // Navegaba a la comunicación después de recargar

        if (Get.focusScope != null) {
          Get.focusScope!.unfocus();
        }

        if (!gotoChat) {
          // 📧 COMUNICACIÓN REGULAR - Navegar al detalle de la comunicación
          if (c is PersonalComunication) {
            // Comunicación regular del personal - ir al detalle
            Get.toNamed(Routes.personalComunicationDetail, arguments: {
              "comunication": c,
              "isPersonal": c.isPersonal
              // Antes era True. Yo lo cambié por diferencias con el detalle de comunicación usual
            });
          } else {
            // Si por alguna razón llega otro tipo, mostrar error
            showSnackBar("Tipo de comunicación no reconocido",
                type: TypeSnackBar.error);
          }
        } else {
          // 💬 CHAT BIDIRECCIONAL - Navegar al chat activo
          if (c is PersonalComunication) {
            PersonalComunication comunicacion = c;

            logger.i('''
            🔍 [DASHBOARD] NAVEGACIÓN DESDE NOTIFICACIÓN (PERSONAL):
              📊 DATOS RECIBIDOS:
                  • idPersonaEstudiante: $idPersonaEstudiante
                  • idPersonaRepresentante: $idPersonaRepresentante
                  • idpersona: $idpersona
                  • idRol: $idRol
                  • comunicacion.asunto: "${comunicacion.asunto}"
                ''');

            // Si no viene en idPersonaEstudiante, extraer del primer destinatario válido
            if (idPersonaEstudiante == null || idPersonaEstudiante == 0) {
              final comunicacionesDetalle =
                  comunicacion.comunicacionesDetalle ?? [];
              if (comunicacionesDetalle.isNotEmpty) {
                // Buscar un destinatario con idreceptor2 válido
                try {
                  final validDestination = comunicacionesDetalle.firstWhere(
                    (detalle) =>
                        detalle.idreceptor2 != null && detalle.idreceptor2! > 0,
                  );
                  idPersonaEstudiante = validDestination.idreceptor2;
                } catch (e) {
                  // Si no hay ninguno válido, usar el primero disponible
                  idPersonaEstudiante =
                      comunicacionesDetalle.first.idreceptor2 ?? 0;
                }
              }
            }

            // Si no viene el idPersonaRepresentante, tirar error.
            if (idPersonaRepresentante == null || idPersonaRepresentante == 0) {
              logger.e(
                  '❌ [DASHBOARD] No se pudo extraer idPersonaRepresentante válido');
              showSnackBar(
                  "Error: No se pudo identificar al representante de la comunicación",
                  type: TypeSnackBar.error);

              return;
            }

            logger.e('''
              🔧 EXTRACCIÓN DE ID ESTUDIANTE:
               • idPersonaEstudiante extraído: $idPersonaEstudiante
               • comunicacionesDetalle.length: ${comunicacion.comunicacionesDetalle?.length ?? 0}
            ''');

            // ✅ NUEVA LÓGICA: Usar ComunicationChatData para navegación segura
            if (idPersonaEstudiante != null && idPersonaEstudiante > 0) {
              // Crear el wrapper con ambos datos necesarios
              final chatData = ComunicationChatData(
                comunicacion: comunicacion,
                idPersonaEstudiante: idPersonaEstudiante,
                idPersonaRepresentante: idPersonaRepresentante,
                nombreChatPartner: nombreChatPartner,
              );

              logger.i(
                  '✅ [DASHBOARD] Navegando a chat con ComunicationChatData - idPersonaEstudiante: $idPersonaEstudiante');

              if (Get.isRegistered<PersonalComunicationChatController>()) {
                // Si ya existe el controlador del chat, cerrar y reabrir con datos correctos
                Get.back();
                Get.toNamed(Routes.personalComunicationChat,
                    arguments: chatData);
              } else {
                // Navegar a la vista de chat con los datos completos
                Get.toNamed(Routes.personalComunicationChat,
                    arguments: chatData);
              }
            } else {
              // Error: no se pudo extraer idPersonaEstudiante
              logger.e(
                  '❌ [DASHBOARD] No se pudo extraer idPersonaEstudiante válido');

              showSnackBar(
                  "Error: No se pudo identificar al estudiante de la comunicación",
                  type: TypeSnackBar.error);
            }
          } else {
            // Error: intentando acceder a chat con tipo incorrecto
            logger.e('''
              ❌ [DASHBOARD] Error al acceder al chat:
                • Tipo recibido:  [33m${c.runtimeType} [0m
                • Esperado: PersonalComunication
                • Datos: $c
              ''');
            showSnackBar(
              "Error al acceder al chat - tipo de comunicación incorrecto\nTipo recibido: ${c.runtimeType}",
              type: TypeSnackBar.error,
            );
          }
        }

        // que se monte otra poagina luego de esta

        GlobalMemory.to.dataNotification = null;
      }
    } else {
      // si soy estudiante
      if (!gotoChat) {
        Get.find<ComunicationsController>()
            .onTapComunication(comunication: c, goTochat: gotoChat);
      }
      GlobalMemory.to.dataNotification = null;
    }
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
