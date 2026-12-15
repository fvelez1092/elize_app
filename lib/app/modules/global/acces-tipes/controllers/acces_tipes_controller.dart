import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/helpers/logger_profile.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
// import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

final logger = getLogger('Helper');

class AccesTipesController extends GetxController {
  final selectedIndex = (-1).obs;

  void selectCard(int index) => selectedIndex.value = index;

  void continueSelection() {
    final index = selectedIndex.value;
    if (index >= 0) {
      onTapCard(
          index, GlobalMemory.to.institution.tiposAccesos[index].idtipoAcceso);
    }
  }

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
    // if (idAccessType != 3) {
    //   return showSnackBar("Tipo de acceso temporalmente deshabilitado", type: TypeSnackBar.warning);
    // }
    // GlobalMemory.to.tipoAccesoSelected = index; porque ya lo hace el metodo de saveAccessTypeSelected
    await GlobalMemory.to.saveAccessTypeSelected(index);
    var nextRoute = Routes.representatives;
    if (GlobalMemory.to.isPersonal) {
      nextRoute = Routes.period;
    } else {
      nextRoute = Routes.representatives;

      if (GlobalMemory.to.accessType.periodosEstudiante != null) {
        if (GlobalMemory.to.accessType.periodosEstudiante!.length == 1) {
          await GlobalMemory.to.savePeriodStudentSelected(0);
          // nextRoute = Routes.splash;
          return getModulesStudent();
        } else {
          nextRoute = Routes.period;
        }
      } else {
        nextRoute = Routes.representatives;
      }
    }
    Get.toNamed(nextRoute);

    // }
  }

  Future<void> getModulesStudent({bool showLoading = false}) async {
    try {
      // forzar un error
      // throw Exception("Error forzado");
      if (showLoading) {
        await EasyLoading.show(
          dismissOnTap: false,
          status: 'Cargando...',
          maskType: EasyLoadingMaskType.black,
        );
      }
      var response = await fetchInitialData(
          showLoading: false,
          idinstitucion: GlobalMemory.to.institution.idinstitucion,
          idperiodo:
              GlobalMemory.to.accessType.periodosEstudiante![0].idperiodo,
          idpersona: GlobalMemory.to.institution.idpersona,
          idpersonaEstudiante: GlobalMemory
              .to.accessType.periodosEstudiante![0].idPersonaEstudiante,
          // indexRol: GlobalMemory.to.isPersonal ? GlobalMemory.to.rolSelectedIndex : null,
          // indexPeriod: GlobalMemory.to.accessType.periodosEstudiante![0]
          idtipoAcceso: GlobalMemory.to.accessType.idtipoAcceso,
          tipoAcceso: GlobalMemory.to.accessType.tipoAcceso,
          // plataforma: "MÓVIL",
          serie: GlobalMemory.to.userIdDevice ?? "",
          ifFirst: true);
      if (showLoading) {
        await EasyLoading.dismiss();
      }
      if (response.ok) {
        // await GlobalMemory.to.saveModulesFromRepresentative(
        //     modules: response,
        //     id: GlobalMemory.to.representatives[index].idpersonaEstudiante);
        if (response.recuperacion) {
          await Get.offAndToNamed(Routes.confirmPassword);
          return;
        }
        await Get.offAllNamed(Routes.dashboard, arguments: response);
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e) {
      logger.e(e);
      if (showLoading) {
        await EasyLoading.dismiss();
      }
      logout(showLoading: false);
      return showSnackBar("Error al cargar los módulos",
          type: TypeSnackBar.error);
    }
  }
}
