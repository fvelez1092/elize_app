import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
// import 'package:pull_to_refresh/pull_to_refresh.dart';

class DashboardController extends GetxController {
  final selectedIndex = 0.obs;
  // final printAppBar = true.obs;
  late ModulesResponse modules;
  late List<Representado> representativesActives;
  late Representado representativeSelected;

  @override
  void onInit()async {
    super.onInit();
    modules = Get.arguments;
    representativesActives = modules.representados;
    representativeSelected = representativesActives.firstWhere(
      (element) => element.idpersonaEstudiante == modules.idpersonaEstudiante,
    );
    
  }
  @override
  void onReady() {
    super.onReady();
    2.5.delay(() => checkNotification());
   
  }
  void checkNotification() {
    if (GlobalMemory.to.haveNotification()) {
       gotoNotification(
        dataNotification: GlobalMemory.to.dataNotification!,
      );

    }
  }

  void onItemTapped(int index) {
    selectedIndex.value = index;
  }

  void onTapCardChangeRepresentative(int index) async {
    // GlobalMemory.to.representativeSelected = index;
    try {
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
      Get.offAllNamed(Routes.dashboard, arguments: modules);
    } on Exception catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  Future<void> refreshData() async {
    // find controllers
  }

  void logOut() {
    GlobalMemory.to.box.erase();
    Get.offAllNamed(Routes.login);
  }
}
