import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/notification_response_model.dart';
import 'package:logger/logger.dart';
import 'package:elize/app/modules/personal-comunication-chat/controllers/personal_comunication_chat_controller.dart';
import 'package:elize/app/modules/personal/individual-chats/controllers/individual_chats_controller.dart';
import 'package:elize/app/modules/personal/personal-classroom/controllers/personal_classroom_controller.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/utils/const_personal.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
// import 'package:pull_to_refresh/pull_to_refresh.dart';

class DashboardController extends GetxController {
  final logger = Logger();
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
    modulesMain = modules.modulos.where((element) => element.menuMovil).toList();
    idModuleSelected.value = modulesMain.first.id;
    super.onInit();
  }

  @override
  void onReady() {
    // GlobalMemory.to.streamController.sink.add(true);
    // 2.5.delay(() => checkNotification());

    // FIX CONSERVADOR: Procesar notificación pendiente cuando dashboard esté listo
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

        goToComunicationFromNotification(
            c: GlobalMemory.to.dataNotification!.datos,
            tab: GlobalMemory.to.dataNotification!.tab,
            idAccessType: GlobalMemory.to.dataNotification!.idAccessType,
            idRepresentative: GlobalMemory.to.dataNotification!.idpersonaEstudiante,
            idpersona: GlobalMemory.to.dataNotification!.idpersona,
            idRol: GlobalMemory.to.dataNotification!.idRol,
            gotoChat: GlobalMemory.to.dataNotification!.comunicacionBidireccional);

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
  // void checkNotification() {
  //   if (GlobalMemory.to.haveNotification()!=null) {
  //      gotoNotification(
  //       dataNotification: GlobalMemory.to.dataNotification!,
  //     );

  //   }
  // }

  goToComunicationFromNotification({
    required dynamic c,
    required Tab tab,
    required int? idRepresentative,
    required int? idpersona,
    required int? idRol,
    required int idAccessType,
    bool gotoChat = false,
  }) async {
    // si soy representante
    if (!GlobalMemory.to.isPersonal && !GlobalMemory.to.isStudent) {
      int? idRepresentativeActual = GlobalMemory.to.haveIdRepresentative();
      if (idRepresentative != idRepresentativeActual) {
        var representative = GlobalMemory.to.representatives!.firstWhere(
            (element) => element.idpersonaEstudiante == idRepresentative);

        // var modules = GlobalMemory.to.haveModulesFromRepresentative(
        //     idPerosnaEstudiante: idRepresentative);
        // var index =
        //     GlobalMemory.to.representatives.indexWhere((element) => element.idpersonaEstudiante == idRepresentative);
        // GlobalMemory.to.representativeSelected = index;
        try {
          var response = await fetchInitialData(
            idinstitucion: GlobalMemory.to.institution.idinstitucion,
            idperiodo: representative.idperiodo,
            idpersona: GlobalMemory.to.institution.idpersona,
            idpersonaEstudiante: representative.idpersonaEstudiante,
            indexRol: null,
            idtipoAcceso: GlobalMemory.to.accessType.idtipoAcceso,
            tipoAcceso: GlobalMemory.to.accessType.tipoAcceso,
            // plataforma: "MÓVIL",
            serie: GlobalMemory.to.userIdDevice ?? "",
          );

          if (response.ok) {
            // await GlobalMemory.to.saveModulesFromRepresentative(
            //     modules: response, id: representative.idpersonaEstudiante);
            if (response.recuperacion) {
              return Get.offAndToNamed(Routes.confirmPassword);
            }
            return Get.offAllNamed(Routes.dashboard, arguments: response);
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
          showSnackBar("Error al cargar los módulos", type: TypeSnackBar.error);
          saveError(
              action: "get",
              error: e.toString(),
              stackTrace: s.toString(),
              proceso:
                  "goToComunicationFromNotification getModules change representante dashboard",
              token: modules.token);
        }

        // return Get.offAllNamed(Routes.dashboard, arguments: response);
      }
      // si tengo registrado la del chat page hacer un poop
      // if (Get.isRegistered<ComunicationChatController>()) {
      //   Get.back();
      // }

      Get.find<ComunicationsController>()
          .onTapComunication(comunication: c, goTochat: gotoChat);

      // remove notification
      GlobalMemory.to.dataNotification = null;
    }
    // si soy personal
    else if (GlobalMemory.to.isPersonal) {
      // primero tengo que validar si estoy en este mismo tipo de acceso, ya que actulmente solo me llegan notificacion para el repre o el student
      if (GlobalMemory.to.accessType.idtipoAcceso != idAccessType) {
        // try {
        //   // no tengo que setearlo solo obtenerlo y hacer la peticion, el tipo de acceso
        //   // var indexTipoAcceso =
        //   //     GlobalMemory.to.institution.tiposAccesos.indexWhere((element) => element.idtipoAcceso == idAccessType);
        //   // // GlobalMemory.to.institution.tiposAccesos[indexTipoAcceso].representatives ;

        //   // tengo que setear el tipo de acceso seleccionado
        //   var index =
        //       GlobalMemory.to.institution.tiposAccesos.indexWhere((element) => element.idtipoAcceso == idAccessType);
        //   GlobalMemory.to.saveAccessTypeSelected(index);

        //   GlobalMemory.to.removeRolSelected();

        //   // setear el representante
        //   // ToDo aqui estoy trabajando ccon personal no tiene nada que ver el representante
        //   GlobalMemory.to.saveIdRepresentative(idRepresentante: idRepresentative!);

        //   var representative =
        //       GlobalMemory.to.representatives!.firstWhere((element) => element.idpersonaEstudiante == idRepresentative);
        //   var response = await fetchInitialData(
        //     idinstitucion: GlobalMemory.to.institution.idinstitucion,
        //     idperiodo: representative.idperiodo,
        //     idpersona: GlobalMemory.to.institution.idpersona,
        //     idpersonaEstudiante: representative.idpersonaEstudiante,
        //     indexRol: null,
        //     idtipoAcceso: GlobalMemory.to.accessType.idtipoAcceso,
        //     tipoAcceso: GlobalMemory.to.accessType.tipoAcceso,
        //     // plataforma: "MÓVIL",
        //     serie: GlobalMemory.to.userIdDevice!,
        //   );

        //   if (response.ok) {
        //     // await GlobalMemory.to.saveModulesFromRepresentative(
        //     //     modules: response, id: representative.idpersonaEstudiante);
        //     if (response.recuperacion) {
        //       return Get.offAndToNamed(Routes.confirmPassword);
        //     }
        //     return Get.offAllNamed(Routes.dashboard, arguments: response);
        //   } else {
        //     if (response.exit == true && GlobalMemory.to.isLogout == false) {
        //       logout(text: response.observacion);
        //     } else {
        //       showSnackBar(response.observacion, type: TypeSnackBar.warning);
        //     }
        //   }
        //   Get.find<ComunicationsController>().onTapComunication(c);

        //   // remove notification
        //   GlobalMemory.to.dataNotification = null;
        // } catch (e, s) {
        //   if (kDebugMode) {
        //     print(e);
        //   }
        //   showSnackBar("Error al cargar los módulos", type: TypeSnackBar.error);
        //   saveError(
        //       action: "get",
        //       error: e.toString(),
        //       stackTrace: s.toString(),
        //       proceso: "goToComunicationFromNotification for tipo acceso personal ¿¿getModules?? dashboard",
        //       token: modules.token);
        // }
      }
      // aqui deberia hacer para el caso de personal y en personal mismo
      else {
        // Get.find<PersonalComunicationController>().;
        // if (GlobalMemory.to.rol.idrol != idRol) {
        //   try {
        //     var response = await fetchInitialData(
        //       idinstitucion: GlobalMemory.to.institution.idinstitucion,
        //       idperiodo: GlobalMemory.to.periodSelected.idperiodo,
        //       idpersona: GlobalMemory.to.institution.idpersona,
        //       idpersonaEstudiante: null,
        //       indexRol: GlobalMemory.to.rolSelectedIndex,
        //       indexPeriod: GlobalMemory.to.periodSelectedIndex,
        //       idtipoAcceso: GlobalMemory.to.accessType.idtipoAcceso,
        //       tipoAcceso: GlobalMemory.to.accessType.tipoAcceso,
        //       // plataforma: "MÓVIL",
        //       serie: GlobalMemory.to.userIdDevice ?? "",
        //     );
        //     if (response.ok) {
        //       // await GlobalMemory.to.saveModulesFromRepresentative(
        //       //     modules: response, id: representative.idpersonaEstudiante);
        //       if (response.recuperacion) {
        //         return Get.offAndToNamed(Routes.confirmPassword);
        //       }
        //       return Get.offAllNamed(Routes.dashboard, arguments: response);
        //     } else {
        //       if (response.exit == true && GlobalMemory.to.isLogout == false) {
        //         logout(text: response.observacion);
        //       } else {
        //         showSnackBar(response.observacion, type: TypeSnackBar.warning);
        //       }
        //     }
        //   } catch (e, s) {
        //     if (kDebugMode) {
        //       print(e);
        //     }
        //     showSnackBar("Error al cargar los módulos", type: TypeSnackBar.error);
        //     saveError(
        //       action: "get",
        //       error: e.toString(),
        //       stackTrace: s.toString(),
        //       proceso: "goToComunicationFromNotification getModules change rol dashboard",
        //       token: modules.token,
        //     );
        //   }
        // }

        if (Get.focusScope != null) {
          Get.focusScope!.unfocus();
        }

        if (!gotoChat) {
          // 📧 COMUNICACIÓN REGULAR - Navegar al detalle de la comunicación
          if (c is PersonalComunication) {
            // Comunicación regular del personal - ir al detalle
            Get.toNamed(Routes.personalComunicationDetail, arguments: {
              "comunication": c,
              "isPersonal": true // Asumiendo que es personal cuando llega aquí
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

            if (kDebugMode) {
              print('''
            🔍 [DASHBOARD] NAVEGACIÓN DESDE NOTIFICACIÓN (PERSONAL):
              📊 DATOS RECIBIDOS:
                  • idRepresentative: $idRepresentative
                  • idpersona: $idpersona
                  • idRol: $idRol
                  • comunicacion.asunto: "${comunicacion.asunto}"
                          ''');
            }

            // ✅ FIX: Extraer idPersonaEstudiante de la notificación de forma segura
            int? idPersonaEstudiante = idRepresentative;

            // Si no viene en idRepresentative, extraer del primer destinatario válido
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

            if (kDebugMode) {
              print('''
   🔧 EXTRACCIÓN DE ID ESTUDIANTE:
      • idPersonaEstudiante extraído: $idPersonaEstudiante
      • comunicacionesDetalle.length: ${comunicacion.comunicacionesDetalle?.length ?? 0}
              ''');
            }

            // ✅ NUEVA LÓGICA: Usar ComunicationChatData para navegación segura
            if (idPersonaEstudiante != null && idPersonaEstudiante > 0) {
              // Crear el wrapper con ambos datos necesarios
              final chatData = ComunicationChatData(
                comunicacion: comunicacion,
                idPersonaEstudiante: idPersonaEstudiante,
              );

              if (kDebugMode) {
                print(
                    '✅ [DASHBOARD] Navegando a chat con ComunicationChatData - idPersonaEstudiante: $idPersonaEstudiante');
              }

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
              if (kDebugMode) {
                print(
                    '❌ [DASHBOARD] No se pudo extraer idPersonaEstudiante válido');
              }
              showSnackBar(
                  "Error: No se pudo identificar al estudiante de la comunicación",
                  type: TypeSnackBar.error);
            }
          } else {
            // Error: intentando acceder a chat con tipo incorrecto
            logger.e('''
❌ [DASHBOARD] Error al acceder al chat:
   • Tipo recibido: [33m${c.runtimeType}[0m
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
      Get.find<ComunicationsController>()
          .onTapComunication(comunication: c, goTochat: gotoChat);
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
    // si me enviand el index del periodo quiere decir que estoy mostrando los roles osea estoy en personal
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
        Get.offAllNamed(Routes.dashboard, arguments: response);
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
