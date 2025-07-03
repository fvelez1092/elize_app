import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/data/models/representative/notification_response_model.dart';
import 'package:elize/app/modules/personal-comunication-chat/controllers/personal_comunication_chat_controller.dart';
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
  final selectedIndex = 0.obs;
  // final printAppBar = true.obs;
  late ModulesResponse modules;
  late List<Module> modulesMain;
  // List<String> periodos = [];
  final periodSelected = "0".obs;
  final idModuleSelected = 0.obs;
  // late List<Representado> representativesActives;
  Representado? representativeSelected;

  // DatosPersonal? personal;

  // Module? collecting;
// profile

  @override
  void onInit() async {
    modules = Get.arguments;
    if (GlobalMemory.to.isStudent) {
      representativeSelected = modules.representados!.first;
    } else if (!GlobalMemory.to.isPersonal) {
      // collecting = modules.modulos.firstWhereOrNull((element) => element.id == 27);
      // if (collecting != null) {
      //   modules.modulos.removeWhere((element) => element.id == 27);
      // }
      // representativesActives = modules.representados;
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
    if (GlobalMemory.to.dataNotification != null) {
      // showModal("title", "message");
      if (GlobalMemory.to.dataNotification!.tab == Tab.comunicacion) {
        goToComunicationFromNotification(
            c: GlobalMemory.to.dataNotification!.datos,
            tab: GlobalMemory.to.dataNotification!.tab,
            idAccessType: GlobalMemory.to.dataNotification!.idAccessType,
            idRepresentative:
                GlobalMemory.to.dataNotification!.idpersonaEstudiante,
            idpersona: GlobalMemory.to.dataNotification!.idpersona,
            idRol: GlobalMemory.to.dataNotification!.idRol,
            gotoChat:
                GlobalMemory.to.dataNotification!.comunicacionBidireccional);
      }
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
          // quiere decir que es una comunicacion que me envio un representante porque solo pueden caer dos tipos de comunicaciones
          // la comunicacion cuando me respondio alguien en el chat, o
          // la comunicacion que me envio un representante
          // entonces aqui estoy cuando un repre me envio una comunicacion
        } else {
          PersonalComunication comunication = c as PersonalComunication;
          if (Get.isRegistered<PersonalComunicationChatController>()) {
            // Get.back();
            // // // eliminar de memory a el controller PersonalComunicationChatController
            // // await Get.delete<PersonalComunicationChatController>();
            // // // eliminar el provedor de ese controlador
            // // await Get.delete<PersonalComunicationChatProvider>();

            // await 1.delay(); // Espera un momento para asegurar la eliminación

            PersonalComunicationChatController controller = Get.find();
            controller.comunication = comunication;
            controller.getDetail();
          } else {
            Get.toNamed(Routes.personalComunicationChat,
                arguments: comunication);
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
