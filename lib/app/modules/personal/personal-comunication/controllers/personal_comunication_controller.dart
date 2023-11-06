import 'dart:async';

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
}
