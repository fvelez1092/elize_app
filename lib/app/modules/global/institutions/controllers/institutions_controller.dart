import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/global/splash/controllers/splash_controller.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class InstitutionsController extends GetxController {
  final selectedIndex = (-1).obs;

  void selectCard(int index) => selectedIndex.value = index;

  void continueSelection() {
    if (selectedIndex.value >= 0) onTapCard(selectedIndex.value);
  }

  void onTapCard(
    int index,
  ) async {
    // GlobalMemory.to.representativeSelected = index;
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
    await GlobalMemory.to.saveInstitutionSelected(index);
    var nextRoute = Routes.accessTypes;
    if (GlobalMemory.to.institution.tiposAccesos.length == 1) {
      await GlobalMemory.to.saveAccessTypeSelected(0);
      if (GlobalMemory.to.institution.tiposAccesos[0].datosPersonal != null) {
        //   return showSnackBar("Tipo de acceso temporalmente deshabilitado", type: TypeSnackBar.warning);
        nextRoute = Routes.period;
      } else if (GlobalMemory
              .to.institution.tiposAccesos[0].periodosEstudiante !=
          null) {
        if (GlobalMemory
                .to.institution.tiposAccesos[0].periodosEstudiante!.length ==
            1) {
          await GlobalMemory.to.savePeriodStudentSelected(0);

          await getModulesStudent(showLoading: true);
          await EasyLoading.dismiss();
          return;
        } else {
          nextRoute = Routes.period;
        }
      } else {
        // si solo tengo un representante lo mando directo a splash
        // if(GlobalMemory.to.institution.tiposAccesos[0].representatives!.length == 1){
        //   GlobalMemory.to.saveRepresentativeSelected(0);
        //   var modules = GlobalMemory.to.haveModulesFromRepresentative(
        //       idPerosnaEstudiante: GlobalMemory.to.institution.tiposAccesos[0].representantes[0].idRepresentante);
        //   Get.offAndToNamed(Routes.dashboard, arguments: modules);
        //   return;
        // }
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
