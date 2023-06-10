import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/comunication_response_model.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/data/models/notification_response_model.dart';
import 'package:elize/app/modules/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/task/controllers/task_controller.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
// import 'package:pull_to_refresh/pull_to_refresh.dart';

class DashboardController extends GetxController {
  final selectedIndex = 0.obs;
  // final printAppBar = true.obs;
  late ModulesResponse modules;
  List<String> periodos = [];
  final periodSelected = "0".obs;
  late List<Representado> representativesActives;
  late Representado representativeSelected;
  Module? collecting;
// profile

  @override
  void onInit() async {
    modules = Get.arguments;
    collecting =
        modules.modulos.firstWhereOrNull((element) => element.id == 27);
    if (collecting != null) {
      modules.modulos.removeWhere((element) => element.id == 27);
    }
    representativesActives = modules.representados;
    representativeSelected = representativesActives.firstWhere(
      (element) => element.idpersonaEstudiante == modules.idpersonaEstudiante,
    );
    periodos.add(
      representativeSelected.periodo,
    );
    super.onInit();
  }

  @override
  void onReady() {
    // GlobalMemory.to.streamController.sink.add(true);
    // 2.5.delay(() => checkNotification());
    if (GlobalMemory.to.dataNotification != null) {
      // showModal("title", "message");
      gotoNotification(
        c: GlobalMemory.to.dataNotification!.datos,
        tab: GlobalMemory.to.dataNotification!.tab,
        idRepresentative: GlobalMemory.to.dataNotification!.idpersonaEstudiante,
      );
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

  gotoNotification(
      {required Comunication c,
      required Tab tab,
      required int idRepresentative}) async {
    //  showModal("title", "message");

    if (tab == Tab.comunicacion) {
      int? idRepresentativeActual = GlobalMemory.to.haveIdRepresentative();
      if (idRepresentative != idRepresentativeActual) {
        var representative = GlobalMemory.to.representatives.firstWhere(
            (element) => element.idpersonaEstudiante == idRepresentative);

        // var modules = GlobalMemory.to.haveModulesFromRepresentative(
        //     idPerosnaEstudiante: idRepresentative);
        var index = GlobalMemory.to.representatives.indexWhere(
            (element) => element.idpersonaEstudiante == idRepresentative);
        GlobalMemory.to.representativeSelected = index;
        var modules = await fetchInitialData(
          idinstitucion: GlobalMemory.to.institution.idinstitucion,
          idperiodo: representative.idperiodo,
          idpersona: GlobalMemory.to.institution.idpersona,
          idpersonaEstudiante: representative.idpersonaEstudiante,
          idtipoAcceso: GlobalMemory.to.accessType.idtipoAcceso,
          tipoAcceso: GlobalMemory.to.accessType.tipoAcceso,
          plataforma: "MÓVIL",
          serie: GlobalMemory.to.userIdDevice!,
        );
        return Get.offAllNamed(Routes.dashboard, arguments: modules);
      }
      Get.find<ComunicationsController>().onTapComunication(c, fromHome: true);

      // remove notification
      GlobalMemory.to.dataNotification = null;
    }
  }

  void onItemTapped(int index) {
    selectedIndex.value = index;
  }

  void onTapCardChangeRepresentative(int index) async {
    // GlobalMemory.to.representativeSelected = index;
    try {
      GlobalMemory.to.representativeSelected = index;
      var modules = await fetchInitialData(
        idinstitucion: GlobalMemory.to.institution.idinstitucion,
        idperiodo: representativesActives[index].idperiodo,
        idpersona: GlobalMemory.to.institution.idpersona,
        idpersonaEstudiante: representativesActives[index].idpersonaEstudiante,
        idtipoAcceso: GlobalMemory.to.accessType.idtipoAcceso,
        tipoAcceso: GlobalMemory.to.accessType.tipoAcceso,
        plataforma: "MÓVIL",
        serie: GlobalMemory.to.userIdDevice!,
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
      Get.offAllNamed(Routes.dashboard, arguments: modules);
    } on Exception catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  void logOut() {
    GlobalMemory.to.box.erase();
    Get.offAllNamed(Routes.login);
  }
}
