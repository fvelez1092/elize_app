import 'package:elize/app/data/models/notification_response_model.dart';
import 'package:elize/app/services/one_signal.dart';
import 'package:get/get.dart';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/routes/app_pages.dart';

class SplashController extends GetxController {
  NotificationResponseModel? notificationResponseModel;

  @override
  void onInit() {
    super.onInit();
    notificationResponseModel = Get.arguments;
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
    final institutions = GlobalMemory.to.haveInstitutions()
        ? GlobalMemory.to.institutions
        : null;

    if (institutions == null) {
      Get.offAndToNamed(Routes.login);
    } else {
      while (GlobalMemory.to.userIdDevice == null) {
        await setDeviceId();
      }
      if (institutions.length == 1) {
        GlobalMemory.to.institutionSelected = 0;
        await GlobalMemory.to.saveInstitutionSelected(0);
        if (GlobalMemory.to.institution.tiposAccesos.length == 1) {
          var idRepresentative = GlobalMemory.to.haveIdRepresentative();
          GlobalMemory.to.tipoAccesoSelected = 0;
          if (idRepresentative != null) {
            try {
              if(notificationResponseModel != null){
                
              }
              var modules = GlobalMemory.to.haveModulesFromRepresentative(
                  idPerosnaEstudiante: idRepresentative);
              Get.offAndToNamed(Routes.dashboard, arguments: modules);
            } catch (e) {
              Get.offAndToNamed(Routes.representatives);
            }
          } else {
            Get.offAndToNamed(Routes.representatives);
          }
        } else {
          Get.offAndToNamed(Routes.accessTypes);
        }
      } else {
        Get.offAndToNamed(Routes.institutions);
      }
    }
  }
}
