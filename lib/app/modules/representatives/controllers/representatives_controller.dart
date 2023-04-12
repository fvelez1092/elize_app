import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class RepresentativesController extends GetxController {
  void onTapCard(
    int index,
  ) async {
    // GlobalMemory.to.representativeSelected = index;
    

    try {
      var modules = await fetchInitialData(
        idinstitucion: GlobalMemory.to.institution.idinstitucion,
        idperiodo: GlobalMemory.to.representatives[index].idperiodo,
        idpersona: GlobalMemory.to.institution.idpersona,
        idpersonaEstudiante:
            GlobalMemory.to.representatives[index].idpersonaEstudiante,
        idtipoAcceso: GlobalMemory.to.accessType.idtipoAcceso,
        tipoAcceso: GlobalMemory.to.accessType.tipoAcceso,
        plataforma: "MÓVIL",
        serie: GlobalMemory.to.userIdDevice!,
      );
      // var representatives = modules.representados; no tiene
      // update the list of representatives
      // GlobalMemory.to.accessType.representatives = representatives;

      Get.offAllNamed(Routes.dashboard, arguments: modules);
    } on Exception catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }
}
