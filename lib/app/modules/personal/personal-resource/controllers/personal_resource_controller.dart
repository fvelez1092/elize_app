import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/data/models/personal/personal_resource_response_model.dart';
import 'package:elize/app/data/providers/personal/resource_personal_provider.dart';
import 'package:elize/app/modules/personal/personal-classroom/controllers/personal_classroom_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class PersonalResourceController extends GetxController {
  var classroomController = Get.find<PersonalClassRoomController>();
  late final Clase subject;
  late final Parcial partialSelected;
  final isLoading = false.obs;
  final searchController = TextEditingController();
  List<PersonalResource> listResources = <PersonalResource>[];
  final listResourcesView = <PersonalResource>[].obs;

  PersonalResourceProvider rp;

  PersonalResourceController({required this.rp});

  @override
  void onInit() async {
    subject = classroomController.dataPartial!.clases!
        .firstWhere((element) => element.idClase == Get.arguments);
    partialSelected = classroomController.partialSelected!;
    await getData();
    super.onInit();
  }

  void onSearchChanged() {
    // if (_debounce?.isActive ?? false) _debounce!.cancel();
    // _debounce = Timer(const Duration(milliseconds: 1000), () {
    // Hacer la petición de búsqueda aquí
    // fetchActiveTask(isFirst: true, search: true);
    isLoading.value = true;
    if (searchController.text.isEmpty) {
      listResourcesView.value = listResources;
      isLoading.value = false;
      return;
    }
    listResourcesView.value = listResources.where((element) {
      return element.nombre!
          .toLowerCase()
          .contains(searchController.text.toLowerCase());
    }).toList();
    isLoading.value = false;
    // });
  }

  void clearSearch() {
    searchController.clear();

    // clear focus and close keyboard
    isLoading.value = true;
    Get.focusScope!.unfocus();
    listResourcesView.value = listResources;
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
      // activitySelected.value = 0;

      isLoading.value = true;
      var response = await rp.getData(
          token: dashboardController.modules.token,
          idclase: subject.idClase!,
          idparcial: partialSelected.idParcial!,
          idcursoparalelo: subject.idCursoParalelo!);
      if (response.ok ?? false) {
        listResourcesView.value = response.datos ?? [];
        listResources = response.datos ?? [];
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion ?? dontCandoIt);
        } else {
          showSnackBar(response.observacion ?? "Error al obtener los recursos",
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
          proceso: "getData resource personal",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteResource(int idResource) async {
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
      // isLoading.value = true;
      var response = await rp.deleteData(
          token: dashboardController.modules.token, idResource: idResource);
      if (response.ok ?? false) {
        showSnackBar(
            response.observacion ?? 'Se elimino correctamente la actividad',
            type: TypeSnackBar.success);
        listResourcesView.removeWhere((element) => element.id == idResource);
        listResources.removeWhere((element) => element.id == idResource);
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion ?? dontCandoIt);
        } else {
          showSnackBar(response.observacion ?? "Error al eliminar el recurso",
              type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      // logger.e(e);
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "delete",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "deleteData resource personal",
          token: dashboardController.modules.token);
    } finally {
      await EasyLoading.dismiss();
      // isLoading.value = false;
    }
  }
}
