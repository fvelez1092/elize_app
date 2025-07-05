import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/providers/representative/institutional_repository_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InstitutionalRepositoryController extends GetxController {
  InstitutionalRepositoryProvider irp;

  final institutionalRepositories = [].obs;

  final searchController2 = TextEditingController();
  // Timer? _debounce2;

  InstitutionalRepositoryController({required this.irp});

  final isLoading = false.obs;
  @override
  void onInit() async {
    await fetchRepositories(isFirst: true);
    super.onInit();
  }

  Future<void> fetchRepositories({bool isFirst = false}) async {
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
      var response = await irp.getResourses(
        token: dashboardController.modules.token,
        idPersonaEstudiante:
            dashboardController.representativeSelected?.idpersonaEstudiante,
      );
      if (response.ok) {
        institutionalRepositories.value = response.datos!;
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
          proceso: "fetchRepositories repository repre",
          token: dashboardController.modules.token);
      // }
    }
    isLoading.value = false;
    // refreshController.refreshCompleted();
    // refreshController.loadComplete();
  }
}
