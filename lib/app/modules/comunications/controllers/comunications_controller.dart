import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/data/models/comunication_dont_read_response_model.dart';
import 'package:elize_app/app/data/providers/comunication_provider.dart';
import 'package:elize_app/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:elize_app/app/modules/utils/my_const.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class ComunicationsController extends GetxController {
  ComunicationsController({required this.cp});

  final navigatorKey = GlobalKey<NavigatorState>();
  final isLoading = false.obs;
  ComunicationProvider cp;

  List<Comunication> dontReadComunications = [];

  @override
  void onInit() async {
    super.onInit();
    await fetchDontReadComunications();
  }

  Future<void> fetchDontReadComunications() async {
    isLoading.value = true;
    try {
      var response = await cp.getDontReadComunication(
          idPediodo: dashboardController.representativeSelected.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          token: Get.find<DashboardController>().modules.token);
      dontReadComunications = response.datos;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    isLoading.value = false;
  }

  void pushNamed(String routeName) {
    // if ya existe la ruta en el stack, eliminala y vuelve a agregarla
    // para que se muestre en la parte superior
    if (navigatorKey.currentState!.canPop()) {
      navigatorKey.currentState!.popUntil((route) => route.isFirst);
    }
    navigatorKey.currentState!.pushNamed(routeName);
  }
}
