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
    // if (GlobalMemory.to.institution.tiposAccesos.length == 1) {
    //   var idRepresentative = GlobalMemory.to.haveIdRepresentative();
    //   GlobalMemory.to.tipoAccesoSelected = 0;
    //   if (idRepresentative != null) {
    //     try {
    //       var modules = GlobalMemory.to.haveModulesFromRepresentative(
    //           idPerosnaEstudiante: idRepresentative);
    //       Get.offAndToNamed(Routes.dashboard, arguments: modules);
    //     } catch (e) {
    //       Get.offAndToNamed(Routes.representatives);
    //     }
    //   } else {
    //     if (GlobalMemory.to.institutions!.length > 1) {
    //       Get.toNamed(Routes.representatives);
    //     } else {
    //       Get.offAndToNamed(Routes.representatives);
    //     }
    //   }
    // }
    // else {
    // GlobalMemory.to.institutionSelected = index; porque ya lo hace el metodo de saveInstitutionSelected
    GlobalMemory.to.saveInstitutionSelected(index);
    var nextRoute = Routes.accessTypes;
    if (GlobalMemory.to.institution.tiposAccesos.length == 1) {
      GlobalMemory.to.saveAccessTypeSelected(0);
      if (GlobalMemory.to.institution.tiposAccesos[0].datosPersonal != null) {
        //   return showSnackBar("Tipo de acceso temporalmente deshabilitado", type: TypeSnackBar.warning);
        nextRoute = Routes.period;
      } else {
        nextRoute = Routes.representatives;
      }
    }
    if (GlobalMemory.to.institutions!.length > 1) {
      Get.toNamed(nextRoute);
    } else {
      Get.offAndToNamed(nextRoute);
    }
    // }
  }
}
