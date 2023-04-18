import 'dart:async';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/comunication_dont_read_response_model.dart';
import 'package:elize/app/data/providers/comunication_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class ComunicationsController extends GetxController {
  ComunicationsController({required this.cp});

  final isLoadingDR = false.obs;
  final isLoading = false.obs;

  ComunicationProvider cp;

  RxList<Comunication> dontReadComunications = <Comunication>[].obs;
  RxList<Comunication> comunications = <Comunication>[].obs;

  final refreshController = RefreshController(initialRefresh: false);

  int page = 1;

  final searchController = TextEditingController();
  Timer? _debounce;

  @override
  void onReady() async {
    super.onReady();
    await fetchComunications(isFirst: true);
    await fetchDontReadComunications();
  }

  Future<void> fetchDontReadComunications() async {
    try {
      isLoadingDR.value = true;
      var response = await cp.getDontReadComunication(
          idPediodo: dashboardController.representativeSelected.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          token: dashboardController.modules.token);
      dontReadComunications.value = response.datos;
      // sort by date desc
      dontReadComunications
          .sort((a, b) => b.fechaComunicacion!.compareTo(a.fechaComunicacion!));
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    isLoadingDR.value = false;
  }

  Future<void> fetchComunications({bool isFirst = false}) async {
    try {
      if (refreshController.isRefresh || isFirst) {
        page = 1;
        isLoading.value = true;
        // comunications.clear();
      }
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
        response.datos.sort((a, b) => b.comunicado2!.compareTo(a.comunicado2!));
        comunications.addAll(response.datos);
      } else {
        isLoading.value = false;
        refreshController.refreshCompleted();
        return refreshController.loadNoData();
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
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
    FocusScope.of(Get.context!).requestFocus(FocusNode());

    fetchComunications(isFirst: true);
  }

  void onTapComunication(Comunication comunication, {bool fromHome = true}) {
    // pushNamed(routeName: '/comunication', comunication: comunication);
     if (fromHome && isLoadingDR.value ) return; 
    comunication.visto = true;
    if (fromHome) {
      comunications
          .firstWhereOrNull((element) => comunication.id == element.id)
          ?.visto = true;
    } else {
      dontReadComunications
          .firstWhereOrNull((element) => comunication.id == element.id)
          ?.visto = true;
    }
    dontReadComunications
        .removeWhere((element) => element.id == comunication.id);
    comunications.refresh();
    dontReadComunications.refresh();
    Get.toNamed(Routes.comunicationDetail, arguments: comunication);
  }
}
