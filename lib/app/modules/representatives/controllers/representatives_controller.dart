import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/data/helper.dart';
import 'package:elize_app/app/routes/app_pages.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class RepresentativesController extends GetxController {
  void onTapCard(int index) async {
    GlobalMemory.to.representativeSelected = index;

    try {
      var modules = await fetchInitialData(
        idinstitucion: GlobalMemory.to.institution.idinstitucion,
        idperiodo: GlobalMemory.to.representative.idperiodo,
        idpersona: GlobalMemory.to.institution.idpersona,
        idpersonaEstudiante: GlobalMemory.to.representative.idpersonaEstudiante,
        idtipoAcceso: GlobalMemory.to.accessType.idtipoAcceso,
        tipoAcceso: GlobalMemory.to.accessType.tipoAcceso,
        plataforma: "MÓVIL",
        serie: "",
      );
      Get.offAllNamed(Routes.dashboard, arguments: modules);
    } on Exception catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }
}
