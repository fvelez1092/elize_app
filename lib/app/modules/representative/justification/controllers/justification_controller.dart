import 'dart:async';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/providers/representative/justification_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class JustificationController extends GetxController {
  JustificationProvider jp;

  final justifications = [].obs;

  final searchController2 = TextEditingController();
  // Timer? _debounce2;

  final isLoading = false.obs;

  JustificationController({required this.jp});

  @override
  void onInit() async {
    await fetchJustifications(isFirst: true);
    super.onInit();
  }

  Future<void> fetchJustifications({bool isFirst = false}) async {
    if (!isFirst) {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        // refreshController.refreshCompleted();
        return;
      }
    }
    try {
      isLoading.value = true;
      var response = await jp.getJustifications(
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        idmatricula: dashboardController.representativeSelected!.idmatricula,
        token: dashboardController.modules.token,
      );
      if (response.ok) {
        justifications.value = response.datos!;
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
      }
      // if (!isFirst) {
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchJustifications justification repre",
          token: dashboardController.modules.token);
      // }
    }
    isLoading.value = false;
    // refreshController.refreshCompleted();
    // refreshController.loadComplete();
  }

  // void onSearchChanged2() {
  //   if (_debounce2?.isActive ?? false) _debounce2!.cancel();
  //   _debounce2 = Timer(const Duration(milliseconds: 1000), () {
  //     // Hacer la petición de búsqueda aquí
  //     fetchJustifications(isFirst: true, search: true);
  //   });
  // }

  // void clearSearch2() {
  //   searchController2.clear();

  //   // clear focus and close keyboard
  //   Get.focusScope!.unfocus();
  //   fetchJustifications(isFirst: true);
  // }

  // @override
  // void onReady() {
  //   super.onReady();
  // }
}
