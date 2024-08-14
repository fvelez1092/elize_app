import 'dart:async';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/comunication/filter_comunication_response_model.dart';
import 'package:elize/app/data/providers/personal/comunication/filter_comunication_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalComunicationController extends GetxController {
  final searchController = TextEditingController();
  Timer? _debounce;
  int page = 1;
  bool noMoreData = false;
  final isLoading = false.obs;

  final isActive = 0.obs;
  ScrollController scrollController1 = ScrollController();
  ScrollController scrollController2 = ScrollController();

  PersonalComunicationProvider cp;

  FilterComunication? filterComunication;

  PersonalComunicationController({required this.cp});

  @override
  void onInit() {
    fetchFilters();
    // fetchActiveTask(isFirst: true);
    // scrollController1.addListener(() {
    //   if (scrollController1.position.pixels == scrollController1.position.maxScrollExtent) {
    //     fetchActiveTask();
    //   }
    // });
    super.onInit();
  }

  Future<void> fetchFilters() async {
    try {
      // if (isFirst) {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!', type: TypeSnackBar.warning);
        return;
      }
      var response = await cp.getFiltros(
        token: dashboardController.modules.token,
      );
      if (response.ok ?? false) {
        filterComunication = response.datos;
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
      // if (!isFirst) {
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      // }
    }
  }

  Future<void> fetchActiveTask({
    bool isFirst = false,
    bool search = false,
  }) async {
    try {
      // if (isFirst) {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!', type: TypeSnackBar.warning);
        return;
      }
      // }

      if (isFirst) {
        page = 1;
        noMoreData = false;
      }
      isLoading.value = true;
      // var response = await cp.getComunications(
      //   idPersonaEstudiante: dashboardController.representativeSelected!.idpersonaEstudiante,
      //   idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
      //   tipo: 1,
      //   page: page,
      //   search: searchController.text,
      //   token: dashboardController.modules.token,
      // );
      // if (response.ok) {
      // if (response.datos!.isNotEmpty) {
      //   if (page == 1) {
      //     coonicationsDontRead.clear();
      //   }
      //   if (response.datos!.length < 10) {
      //     noMoreData = true;
      //   }
      //   coonicationsDontRead.addAll(response.datos!);
      // } else {
      //   if (isFirst) {
      //     coonicationsDontRead.clear();
      //   }

      //   noMoreData = true;
      // }
      // } else {
      //   if (response.exit == true && GlobalMemory.to.isLogout == false) {
      //     logout(text: response.observacion);
      //   } else {
      //     showSnackBar(response.observacion, type: TypeSnackBar.warning);
      //   }
      // }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      // if (!isFirst) {
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      // }
    }
    isLoading.value = false;
    page++;
  }

  void onPageChanged(int index) {
    // page = index + 1;
    // fetchActiveTask(isFirst: true);
  }
  void onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 1000), () {
      // Hacer la petición de búsqueda aquí
      fetchActiveTask(isFirst: true, search: true);
    });
  }

  void clearSearch() {
    searchController.clear();

    // clear focus and close keyboard
    Get.focusScope!.unfocus();
    fetchActiveTask(isFirst: true);
  }

  @override
  void onClose() {}

  final List<Map> fcategories = [
    {"id": "1", "name": "Notificaciones", "selected": false.obs},
    {"id": "2", "name": "Comunicados", "selected": true.obs},
    {"id": "3", "name": "Tareas", "selected": false.obs},
    {"id": "4", "name": "Evaluaciones", "selected": false.obs},
    {"id": "5", "name": "Recursos", "selected": false.obs},
  ];

  final List<Map> ftypes = [
    {"id": "1", "name": "Todos", "selected": false.obs},
  ];

  final List<Map> fpriorities = [
    {"id": "2", "name": "Normal", "selected": false.obs},
    {"id": "3", "name": "Preocupante", "selected": false.obs},
    {"id": "4", "name": "Urgente", "selected": false.obs},
  ];

  final List<Map> ffiles = [
    {"id": "1", "name": "Comunicaciones con archivos", "selected": false.obs},
    {"id": "2", "name": "Comunicaciones sin archivos", "selected": false.obs},
  ];
}
