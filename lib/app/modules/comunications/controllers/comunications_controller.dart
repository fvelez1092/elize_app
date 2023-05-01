import 'dart:async';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/comunication_response_model.dart';
import 'package:elize/app/data/providers/comunication_provider.dart';
import 'package:elize/app/modules/home/controllers/home_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class ComunicationsController extends GetxController {
  ComunicationsController({required this.cp});

  final isLoading = false.obs;

  ComunicationProvider cp;
  final more5 = false.obs;

  RxList<Comunication> comunications = <Comunication>[].obs;

  final refreshController = RefreshController(initialRefresh: false);

  int page = 1;

  final searchController = TextEditingController();
  Timer? _debounce;

  @override
  void onReady() async {
    super.onReady();
    await fetchComunications(isFirst: true);
  }

  Future<void> fetchComunications({bool isFirst = false}) async {
    try {
      if (!isFirst) {
        final conecction = ConnectionSubscriptionController.to.status.value;
        if (conecction == ConnecctionStatus.offline) {
          showSnackBar('ups!', 'No Tienes Conexión a Internet');
          refreshController.refreshCompleted();
          return;
        }
      }
      if (refreshController.isRefresh || isFirst) {
        page = 1;
        isLoading.value = true;
        // comunications.clear();
      }
      isLoading.value = true;
      var response = await cp.getComunication(
        idPediodo: dashboardController.representativeSelected.idperiodo,
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
        token: dashboardController.modules.token,
        page: page,
        search: searchController.text,
      );
      // sort by date desc
      if (response.datos.isNotEmpty) {
        if (page == 1) {
          comunications.clear();
        }
        response.datos.sort((a, b) => b.comunicado2!.compareTo(a.comunicado2!));
        comunications.addAll(response.datos);
      } else {
        isLoading.value = false;
        comunications.value = [];
        refreshController.refreshCompleted();
        return refreshController.loadNoData();
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      if (!isFirst) {
        showSnackBar("ups", dontEthernet);
      }
    }
    isLoading.value = false;
    refreshController.refreshCompleted();
    refreshController.loadComplete();
    page = page + 1;
  }

  void onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 1200), () {
      // Hacer la petición de búsqueda aquí
      fetchComunications(isFirst: true);
    });
  }

  void clearSearch() {
    searchController.clear();

    // clear focus and close keyboard
    Get.focusScope!.unfocus();

    fetchComunications(isFirst: true);
  }

  void addComunication(Comunication comunication) {
    // recorrer comunicaciones para meterla antes de que la fecha sea mayor

    // for (var i = 0; i < comunications.length; i++) {
    //   if (comunication.fechaComunicacion!
    //       .isBefore(comunications[i].fechaComunicacion!)) {
    //     comunications.insert(i, comunication);
    //     // delete last element
    //     comunications.removeLast();
    //     return;
    //   }
    // }
    // only push home becose is rigth now 
    comunications.insert(0, comunication);
    // delete last element
    comunications.removeLast();
  }

  void onTapComunication(Comunication comunication, {bool fromHome = true, }) {
    // pushNamed(routeName: '/comunication', comunication: comunication);
    // remove focus and close keyboard
    Get.focusScope!.unfocus();

    if (isLoading.value) return;
    comunication.visto = true;
    if (fromHome) {
      comunications
          .firstWhereOrNull((element) => comunication.id == element.id)
          ?.visto = true;
    }
    if (!fromHome) {
      Get.find<HomeController>()
          .dontReadComunications
          .firstWhereOrNull((element) => comunication.id == element.id)
          ?.visto = true;
    }
    //  else {
    //   dontReadComunications
    //       .firstWhereOrNull((element) => comunication.id == element.id)
    //       ?.visto = true;
    // }
    Get.find<HomeController>()
        .dontReadComunications
        .removeWhere((element) => element.id == comunication.id);
    comunications.refresh();
    // dontReadComunications.refresh();
    Get.toNamed(Routes.comunicationDetail, arguments: comunication);
  }
}
