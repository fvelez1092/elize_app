import 'dart:async';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/personal/activity_response_model.dart';
import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/data/providers/personal/activity_provider.dart';
import 'package:elize/app/modules/personal/personal-classroom/controllers/personal_classroom_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class PersonalActivityController extends GetxController {
  var classroomController = Get.find<PersonalClassRoomController>();
  late final Clase subject;
  late final Parcial partialSelected;
  final activitySelected = 0.obs;

  List<Activity> listActivities = <Activity>[];
  final listActivitiesView = <Activity>[].obs;
  final isLoading = false.obs;
  final isLoading2 = false.obs;

  final ActivityProvider ap;
  TextEditingController serachController = TextEditingController();

  final searchController = TextEditingController();

  Timer? _debounce;

  PersonalActivityController({required this.ap});

  @override
  void onInit() async {
    subject = classroomController.dataPartial!.clases!
        .firstWhere((element) => element.idClase == Get.arguments);
    partialSelected = classroomController.partialSelected!;
    await getData();
    super.onInit();
  }

  void onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 1000), () {
      // Hacer la petición de búsqueda aquí
      // fetchActiveTask(isFirst: true, search: true);
      isLoading.value = true;
      if (searchController.text.isEmpty) {
        listActivitiesView.value = listActivities;
        isLoading.value = false;
        return;
      }
      listActivitiesView.value = listActivities.where((element) {
        return element.nombre!
            .toLowerCase()
            .contains(searchController.text.toLowerCase());
      }).toList();
      isLoading.value = false;
    });
  }

  void clearSearch() {
    searchController.clear();

    // clear focus and close keyboard
    isLoading.value = true;
    Get.focusScope!.unfocus();
    listActivitiesView.value = listActivities;
    isLoading.value = false;
  }

  Future<void> getData() async {
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        // refreshController.refreshCompleted();
        return;
      }
      activitySelected.value = 0;

      isLoading.value = true;
      var response = await ap.getData(
          token: dashboardController.modules.token,
          idclase: subject.idClase!,
          idparcial: partialSelected.idParcial!,
          idcursoparalelo: subject.idCursoParalelo!);
      if (response.ok ?? false) {
        listActivitiesView.value = response.datos ?? [];
        listActivities = response.datos ?? [];
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion ?? dontCandoIt);
        } else {
          showSnackBar(
              response.observacion ?? "Error al obtener las actividades",
              type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      // logger.e(e);
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getData activity personal",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteActivity(int idActivity) async {
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        // refreshController.refreshCompleted();
        return;
      }
      await EasyLoading.show(
        dismissOnTap: false,
        status: 'Cargando...',
        maskType: EasyLoadingMaskType.black,
      );
      isLoading2.value = true;
      var response = await ap.deleteData(
          token: dashboardController.modules.token, idactividad: idActivity);
      if (response.ok ?? false) {
        showSnackBar(
            response.observacion ?? 'Se elimino correctamente la actividad',
            type: TypeSnackBar.success);
        listActivitiesView.removeWhere((element) => element.id == idActivity);
        listActivities.removeWhere((element) => element.id == idActivity);
        activitySelected.value = 0;
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion ?? dontCandoIt);
        } else {
          showSnackBar(response.observacion ?? "Error al eliminar la actividad",
              type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      // logger.e(e);
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      // showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "delete",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "deleteActivity activity personal",
          token: dashboardController.modules.token);
    } finally {
      await EasyLoading.dismiss();
      isLoading2.value = false;
    }
  }
}
