import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
// import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:get/get.dart';

class AccesTipesController extends GetxController {
  void onTapCard(
    int index,
    int idAccessType,
  ) async {
    // GlobalMemory.to.representativeSelected = index;

    // var idRepresentative = GlobalMemory.to.haveIdRepresentative();
    // if (idRepresentative != null) {
    //   try {
    //     var modules = GlobalMemory.to.haveModulesFromRepresentative(
    //         idPerosnaEstudiante: idRepresentative);
    //     Get.offAndToNamed(Routes.dashboard, arguments: modules);
    //   } catch (e) {
    //     if (idAccessType != 3) {
    //       return showSnackBar("Tipo de acceso temporalmente deshabilitado",
    //           type: TypeSnackBar.warning);
    //     }
    //     if (GlobalMemory.to.accessType.datosPersonal!.length > 1) {
    //       Get.toNamed(Routes.representatives);
    //     } else {
    //       Get.offAndToNamed(Routes.representatives);
    //     }
    //   }
    // } else {
    if (idAccessType != 3) {
      return showSnackBar("Tipo de acceso temporalmente deshabilitado", type: TypeSnackBar.warning);
    }
    // GlobalMemory.to.tipoAccesoSelected = index; porque ya lo hace el metodo de saveAccessTypeSelected
    await GlobalMemory.to.saveAccessTypeSelected(index);
    var nextRoute = Routes.representatives;
    if (GlobalMemory.to.isPersonal) {
      nextRoute = Routes.period;
    } else {
      nextRoute = Routes.representatives;
    }
    Get.toNamed(nextRoute);

    // }
  }
}
