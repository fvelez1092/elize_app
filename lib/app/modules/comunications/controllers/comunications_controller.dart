import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/data/models/comunication_dont_read_response_model.dart';
import 'package:elize_app/app/data/providers/comunication_provider.dart';
import 'package:elize_app/app/modules/utils/my_const.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class ComunicationsController extends GetxController {
  ComunicationsController({required this.cp});

  Comunication? comunicationSelected;

  final navigatorKey = GlobalKey<NavigatorState>();
  final isLoading = false.obs;
  ComunicationProvider cp;

  RxList<Comunication> dontReadComunications = <Comunication>[].obs;
  final refreshController = RefreshController(initialRefresh: false);

  @override
  void onInit() async {
    super.onInit();
    await fetchDontReadComunications(isFirst: true);
  }

  Future<void> fetchDontReadComunications({bool isFirst = false}) async {
    try {
      if (refreshController.isRefresh || isFirst) {
        isLoading.value = true;
        dontReadComunications.clear();
      }
      var response = await cp.getDontReadComunication(
          idPediodo: dashboardController.representativeSelected.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          token: dashboardController.modules.token);
      dontReadComunications.value = response.datos;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    isLoading.value = false;
    refreshController.refreshCompleted();
    refreshController.loadComplete();
  }

  // void pushNamed(
  //     {required String routeName, required Comunication comunication}) {
  //   // if ya existe la ruta en el stack, eliminala y vuelve a agregarla
  //   // para que se muestre en la parte superior
  //   if (navigatorKey.currentState!.canPop()) {
  //     navigatorKey.currentState!.popUntil((route) => route.isFirst);
  //   }
  //   comunicationSelected = comunication;
  //   navigatorKey.currentState!.pushNamed(routeName, arguments: comunication);
  // }
}
