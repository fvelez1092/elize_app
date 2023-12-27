import 'dart:async';

import 'package:elize/app/data/models/personal/activity_response_model.dart';
import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/data/providers/personal/activity_provider.dart';
import 'package:elize/app/modules/personal/personal-classroom/controllers/personal_classroom_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalActivitieController extends GetxController {
  var classroomController = Get.find<PersonalClassRoomController>();
  late final Clase subject;
  late final Parcial partialSelected;

  final listActivitie = <Activity>[].obs;
  final isLoading = false.obs;

  final ActivityProvider ap;
  TextEditingController serachController = TextEditingController();

  final searchController = TextEditingController();
  
  Timer? _debounce;

  PersonalActivitieController({required this.ap});

  @override
  void onInit() async {
    subject = classroomController.dataPartial!.clases!.firstWhere((element) => element.idClase == Get.arguments);
    partialSelected = classroomController.partialSelected!;
    await getData();
    super.onInit();
  }

  void onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 1000), () {
      // Hacer la petición de búsqueda aquí
      // fetchActiveTask(isFirst: true, search: true);
    });
  }

  void clearSearch() {
    searchController.clear();

    // clear focus and close keyboard
    Get.focusScope!.unfocus();
    // fetchActiveTask(isFirst: true);
  }

  Future<void> getData() async {
    try {
      isLoading.value = true;
      var response = await ap.getData(
          token: dashboardController.modules.token,
          idclase: subject.idClase!,
          idparcial: partialSelected.idParcial!,
          idcursoparalelo: subject.idCursoParalelo!);
      if (response.ok ?? false) {
        listActivitie.value = response.datos ?? [];
      } else {
        showSnackBar(response.observacion ?? unexpectedError, type: TypeSnackBar.warning);
      }
    } catch (e) {
      // print(e);
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      // showSnackBar(unexpectedError, type: TypeSnackBar.error);
    } finally {
      isLoading.value = false;
    }
  }
}
