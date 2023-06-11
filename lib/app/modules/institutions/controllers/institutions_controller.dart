import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:get/get.dart';

class InstitutionsController extends GetxController {
  void onTapCard(
    int index,
  ) async {
    // GlobalMemory.to.representativeSelected = index;
    GlobalMemory.to.saveInstitutionSelected(index);
    GlobalMemory.to.institutionSelected = index;
    if (GlobalMemory.to.institution.tiposAccesos.length == 1) {
      var idRepresentative = GlobalMemory.to.haveIdRepresentative();
      GlobalMemory.to.tipoAccesoSelected = 0;
      if (idRepresentative != null) {
        try {
          var modules = GlobalMemory.to.haveModulesFromRepresentative(
              idPerosnaEstudiante: idRepresentative);
          Get.offAndToNamed(Routes.dashboard, arguments: modules);
        } catch (e) {
          Get.offAndToNamed(Routes.representatives);
        }
      } else {
        if (GlobalMemory.to.institutions!.length > 1) {
          Get.toNamed(Routes.representatives);
        } else {
          Get.offAndToNamed(Routes.representatives);
        }
      }
    } else {
      if (GlobalMemory.to.institutions!.length > 1) {
        Get.toNamed(Routes.accessTypes);
      } else {
        Get.offAndToNamed(Routes.accessTypes);
      }
    }
  }
}
