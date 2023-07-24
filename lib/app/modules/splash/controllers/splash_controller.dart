import 'dart:async';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:elize/app/services/one_signal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  // on init
  @override
  void onInit() {
    GlobalMemory.to.height = Get.height;
    GlobalMemory.to.width = Get.width;
    GlobalMemory.to.padding = EdgeInsets.symmetric(horizontal: Get.width * 0.06);
    super.onInit();
  }

  @override
  void onReady() async {
    super.onReady();

    // GlobalMemory.to.box.erase();
    await fechData();
  }

  Future<void> fechData() async {
    // await 3 seconds
    // await 3.delay();
    // clear representantes
    // GlobalMemory.to.box.erase();
    // final institutions = GlobalMemory.to.haveInstitutions()
    //     ? GlobalMemory.to.institutions
    //     : null;
    // if (institutions == null) {
    //   Get.offAndToNamed(Routes.login);
    // } else {
    //   while (GlobalMemory.to.userIdDevice == null) {
    //     await setDeviceId();
    //   }
    //   if (institutions.length == 1) {
    //     if (institutions[0].recuperacion) {
    //       return Get.offAndToNamed(Routes.confirmPassword);
    //     }
    //     GlobalMemory.to.institutionSelected = 0;
    //     await GlobalMemory.to.saveInstitutionSelected(0);
    //     if (GlobalMemory.to.institution.tiposAccesos.length == 1) {
    //       GlobalMemory.to.tipoAccesoSelected = 0;

    //       var idRepresentative = GlobalMemory.to.haveIdRepresentative();
    //       if (idRepresentative != null) {
    //         try {
    //           var representative = GlobalMemory.to.representatives.firstWhere(
    //               (element) => element.idpersonaEstudiante == idRepresentative);

    //           // var modules = GlobalMemory.to.haveModulesFromRepresentative(
    //           //     idPerosnaEstudiante: idRepresentative);
    //           var index = GlobalMemory.to.representatives.indexWhere(
    //               (element) => element.idpersonaEstudiante == idRepresentative);
    //           GlobalMemory.to.representativeSelected = index;
    //           try {
    //             var response = await fetchInitialData(
    //                 idinstitucion: GlobalMemory.to.institution.idinstitucion,
    //                 idperiodo: representative.idperiodo,
    //                 idpersona: GlobalMemory.to.institution.idpersona,
    //                 idpersonaEstudiante: representative.idpersonaEstudiante,
    //                 idtipoAcceso: GlobalMemory.to.accessType.idtipoAcceso,
    //                 tipoAcceso: GlobalMemory.to.accessType.tipoAcceso,
    //                 plataforma: "MÓVIL",
    //                 serie: GlobalMemory.to.userIdDevice!,
    //                 showLoading: false);

    //             if (response.ok) {
    //               await GlobalMemory.to.saveModulesFromRepresentative(
    //                   modules: response,
    //                   id: representative.idpersonaEstudiante);
    //               if (response.recuperacion) {
    //                 return Get.offAndToNamed(Routes.confirmPassword);
    //               }
    //               Get.offAllNamed(Routes.dashboard, arguments: response);
    //             } else {
    //               if (response.exit == true &&
    //                   GlobalMemory.to.isLogout == false) {
    //                 logout(text: response.observacion);
    //               } else {
    //                 showSnackBar(response.observacion,
    //                     type: TypeSnackBar.warning);
    //               }
    //             }

    //             Get.offAndToNamed(Routes.dashboard, arguments: response);
    //           } catch (e) {
    //             // print(e);
    //           }
    //         } catch (e) {
    //           Get.offAndToNamed(Routes.representatives);
    //         }
    //       }

    //        else {
    //         Get.offAndToNamed(Routes.representatives);
    //       }
    //     } else {
    //       Get.offAndToNamed(Routes.accessTypes);
    //     }
    //   } else {
    //     Get.offAndToNamed(Routes.institutions);
    //   }
    // }

    // nueva logica
    // si ya tengo un estudiante seleccionado
    int? idRepresentative = GlobalMemory.to.haveIdRepresentative();
    if (idRepresentative != null) {
      while (GlobalMemory.to.userIdDevice == null) {
        await setDeviceId();
      }
      // si estoy aqui quiere decir que ya tengo en memoria la institucion y el tipo de acceso
      GlobalMemory.to.haveInstitutions();
      GlobalMemory.to.haveInstitutionSelected();

      GlobalMemory.to.haveAccessTypeSelected();
      var representative =
          GlobalMemory.to.representatives.firstWhere((element) => element.idpersonaEstudiante == idRepresentative);

      // var modules = GlobalMemory.to.haveModulesFromRepresentative(
      //     idPerosnaEstudiante: idRepresentative);
      var index =
          GlobalMemory.to.representatives.indexWhere((element) => element.idpersonaEstudiante == idRepresentative);
      GlobalMemory.to.representativeSelected = index;

      // por lo tanto ya tengo en memoria la institucion y el tipo de acceso

      try {
        final conecction = ConnectionSubscriptionController.to.status.value;
        if (conecction == ConnecctionStatus.offline) {
          return showSnackBar('¡No tienes conexión a internet!', type: TypeSnackBar.warning);
          // refreshController.refreshCompleted();
        }
        var response = await fetchInitialData(
            idinstitucion: GlobalMemory.to.institution.idinstitucion,
            idperiodo: representative.idperiodo,
            idpersona: GlobalMemory.to.institution.idpersona,
            idpersonaEstudiante: representative.idpersonaEstudiante,
            idtipoAcceso: GlobalMemory.to.accessType.idtipoAcceso,
            tipoAcceso: GlobalMemory.to.accessType.tipoAcceso,
            plataforma: "MÓVIL",
            serie: GlobalMemory.to.userIdDevice!,
            showLoading: false);

        if (response.ok) {
          // await GlobalMemory.to.saveModulesFromRepresentative(
          //     modules: response, id: representative.idpersonaEstudiante);
          if (response.recuperacion) {
            return Get.offAndToNamed(Routes.confirmPassword);
          }
          Get.offAllNamed(Routes.dashboard, arguments: response);
        } else {
          if (response.exit == true && GlobalMemory.to.isLogout == false) {
            logout(text: response.observacion);
          } else {
            showSnackBar(response.observacion, type: TypeSnackBar.warning);
          }
        }

        Get.offAndToNamed(Routes.dashboard, arguments: response);
      } catch (e) {
        // print(e);
        showSnackBar("Error al cargar los modulos", type: TypeSnackBar.error);
      }
    } else {
      // si tengo instituciones
      if (GlobalMemory.to.haveInstitutions()) {
        // si solo tengo una institucion
        while (GlobalMemory.to.userIdDevice == null) {
          await setDeviceId();
        }
        if (GlobalMemory.to.institutions!.length == 1) {
          GlobalMemory.to.saveInstitutionSelected(0);
          var nextRoute = Routes.accessTypes;
          if (GlobalMemory.to.institution.tiposAccesos.length < 2) {
            GlobalMemory.to.saveAccessTypeSelected(0);
            nextRoute = Routes.representatives;
          }
          if (GlobalMemory.to.institutions!.length > 1) {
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
