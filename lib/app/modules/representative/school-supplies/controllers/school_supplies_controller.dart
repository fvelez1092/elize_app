import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/school_supplies_response_model.dart';
import 'package:elize/app/data/providers/representative/shool_supplies_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class SchoolSuppliesController extends GetxController {
  final isLoading = true.obs;
  SchoolSuppliesProvider ssp;

  final utiles = <UtilEscolar>[].obs;

  SchoolSuppliesController({required this.ssp});

  @override
  void onInit() {
    getSchoolSupplies();
    super.onInit();
  }

  Future<void> getSchoolSupplies() async {
    // await GlobalMemory.to.removeNotification();
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }
      // isloading.value = true;
      await EasyLoading.show(
        dismissOnTap: false,
        status: 'Cargando...',
        maskType: EasyLoadingMaskType.black,
      );
      var response = await ssp.getData(
        idPediodo: dashboardController.representativeSelected!.idperiodo,
        idcursoParalelo:
            dashboardController.representativeSelected!.idcursoparalelo,
        idpersonEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        token: dashboardController.modules.token,
      );
      if (response.ok ?? false) {
        utiles.value = response.datos ?? [];
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion ?? "error al obtener información",
              type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getSchoolSupplies utiles_escolares repre",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
      await EasyLoading.dismiss();
    }
  }
}
