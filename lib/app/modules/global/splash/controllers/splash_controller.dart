import 'dart:async';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:elize/app/services/one_signal.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  final loading = true.obs;
  // on init
  @override
  void onInit() async {
    GlobalMemory.to.padding =
        EdgeInsets.symmetric(horizontal: Get.width * 0.035);
    // await GlobalMemory.to.box.erase();
    // remove box
    super.onInit();
  }

  @override
  void onReady() async {
    fechData();
    super.onReady();
  }

  Future<void> fechData() async {
    loading.value = true;
    // nueva logica
    // si ya tengo un estudiante seleccionado
    int? idRepresentative = GlobalMemory.to.haveIdRepresentative();
    int? indexRol = GlobalMemory.to.haveRol();
    int? periodStudentSelected = GlobalMemory.to.havePeriodStudentSelected();

    bool isTest = GlobalMemory.to.box.read("isTest") ?? false;
    if (isTest) {
      GlobalMemory.to.apiUrl = apiUrlTest;
    } else {
      GlobalMemory.to.apiUrl = apiUrl;
    }
    // si tengo un representante seleccionado

    // representative or personal
    if (idRepresentative != null ||
        indexRol != null ||
        periodStudentSelected != null) {
      while (GlobalMemory.to.userIdDevice == null) {
        await setDeviceId();
      }
      try {
        // si estoy aqui quiere decir que ya tengo en memoria la institucion y el tipo de acceso
        GlobalMemory.to.haveInstitutions();
        GlobalMemory.to.haveInstitutionSelected();

        GlobalMemory.to.haveAccessTypeSelected();
        var representative = GlobalMemory.to.representatives?.firstWhereOrNull(
            (element) => element.idpersonaEstudiante == idRepresentative);

        if (idRepresentative == null) {
          GlobalMemory.to.havePeriodSelected();
        }

        if (periodStudentSelected != null) {
          return getModulesStudent();
        }

        // por lo tanto ya tengo en memoria la institucion y el tipo de acceso

        final conecction = ConnectionSubscriptionController.to.status.value;
        if (conecction == ConnecctionStatus.offline) {
          return showSnackBar('¡No tienes conexión a internet!',
              type: TypeSnackBar.warning);
          // refreshController.refreshCompleted();
        }
        var response = await fetchInitialData(
            idinstitucion: GlobalMemory.to.institution.idinstitucion,
            idperiodo: idRepresentative != null
                ? representative!.idperiodo
                : GlobalMemory.to.periodSelected.idperiodo,
            idpersona: GlobalMemory.to.institution.idpersona,
            idpersonaEstudiante: representative?.idpersonaEstudiante,
            indexRol: indexRol,
            indexPeriod:
                indexRol != null ? GlobalMemory.to.periodSelectedIndex : null,
            idtipoAcceso: GlobalMemory.to.accessType.idtipoAcceso,
            tipoAcceso: GlobalMemory.to.accessType.tipoAcceso,
            // plataforma: "MÓVIL",
            serie: GlobalMemory.to.userIdDevice ?? "",
            showLoading: false);
        loading.value = false;
        if (response.ok) {
          // await GlobalMemory.to.saveModulesFromRepresentative(
          //     modules: response, id: representative.idpersonaEstudiante);
          if (response.recuperacion) {
            return Get.offAndToNamed(Routes.confirmPassword);
          }
          return Get.offAllNamed(Routes.dashboard, arguments: response);
          // return Get.offAllNamed(Routes.classSchedule);
        } else {
          if (response.exit == true && GlobalMemory.to.isLogout == false) {
            logout(text: response.observacion);
          } else {
            showSnackBar(response.observacion, type: TypeSnackBar.warning);
          }
        }

        // Get.offAllNamed(Routes.dashboard, arguments: response);
      } catch (e) {
        if (kDebugMode) {
          print(e);
        }
        loading.value = false;
        logout(
          showLoading: false,
        );
        showSnackBar("Error al cargar los módulos", type: TypeSnackBar.error);
        //  saveError(
        //   action: "post",
        //   error: e.toString(),
        //   stackTrace: s.toString(),
        //   proceso: "registerJustification justificationRegister repre",
        //   token: dashboardController.modules.token);
      }
    } else {
      if (GlobalMemory.to.haveInstitutions()) {
        // si solo tengo una institucion
        while (GlobalMemory.to.userIdDevice == null) {
          await setDeviceId();
        }
        if (GlobalMemory.to.institutions!.length == 1) {
          GlobalMemory.to.saveInstitutionSelected(0);
          var nextRoute = Routes.accessTypes;
          if (GlobalMemory.to.institution.tiposAccesos.length == 1) {
            await GlobalMemory.to.saveAccessTypeSelected(0);

            if (GlobalMemory.to.accessType.datosPersonal != null) {
              nextRoute = Routes.period;
              // si tengo solo un periodo
              if (GlobalMemory.to.accessType.datosPersonal!.length == 1) {
                await GlobalMemory.to.savePeriodSelected(0);
                nextRoute = Routes.representatives;
              }
            } else {
              if (GlobalMemory.to.accessType.periodosEstudiante != null) {
                if (GlobalMemory.to.accessType.periodosEstudiante!.length ==
                    1) {
                  await GlobalMemory.to.savePeriodStudentSelected(0);
                  // nextRoute = Routes.splash;
                  getModulesStudent();
                } else {
                  nextRoute = Routes.period;
                }
              } else {
                nextRoute = Routes.representatives;
              }
            }
          }

          if (GlobalMemory.to.institution.tiposAccesos.length > 1) {
            Get.toNamed(nextRoute);
          } else {
            Get.offAndToNamed(nextRoute);
          }
        } else {
          Get.offAndToNamed(Routes.institutions);
        }
      } else {
        GlobalMemory.to.box.erase();
        GlobalMemory.to.institutions = null;
        Get.offAndToNamed(Routes.login);
      }
    }
  }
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
        idperiodo: GlobalMemory.to.accessType.periodosEstudiante![0].idperiodo,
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
        return Get.offAndToNamed(Routes.confirmPassword);
      }
      while (GlobalMemory.to.userIdDevice == null) {
        await setDeviceId();
      }
      return Get.offAllNamed(Routes.dashboard, arguments: response);
    } else {
      if (response.exit == true && GlobalMemory.to.isLogout == false) {
        logout(text: response.observacion);
      } else {
        showSnackBar(response.observacion, type: TypeSnackBar.warning);
      }
    }
  } catch (e) {
    if (kDebugMode) {
      print(e);
    }
    if (showLoading) {
      await EasyLoading.dismiss();
    }
    logout(showLoading: false);
    return showSnackBar("Error al cargar los módulos",
        type: TypeSnackBar.error);
  }
}
