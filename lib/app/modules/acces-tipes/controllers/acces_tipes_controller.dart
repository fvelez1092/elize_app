import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:get/get.dart';

class AccesTipesController extends GetxController {
  void onTapCard(
    int index,
  ) async {
    // GlobalMemory.to.representativeSelected = index;
    GlobalMemory.to.tipoAccesoSelected = index;
    await GlobalMemory.to.saveAccessTypeSelected(index);
    var idRepresentative = GlobalMemory.to.haveIdRepresentative();
    if (idRepresentative != null) {
      try {
        var modules = GlobalMemory.to.haveModulesFromRepresentative(
            idPerosnaEstudiante: idRepresentative);
        Get.offAndToNamed(Routes.dashboard, arguments: modules);
      } catch (e) {
        Get.offAndToNamed(Routes.representatives);
      }
    } else {
      Get.offAndToNamed(Routes.representatives);
    }
  }
}
