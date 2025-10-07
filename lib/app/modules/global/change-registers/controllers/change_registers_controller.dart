import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/representative/version_response_model.dart';
import 'package:elize/app/data/providers/global/version_provider.dart';
import 'package:elize/app/helpers/logger_profile.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

final logger = getLogger('ChangeRegistersController');

class ChangeRegistersController extends GetxController {
  VersionProvider vp;
  final versions = <Version>[].obs;

  ChangeRegistersController({
    required this.vp,
  });

  @override
  void onInit() async {
    await getVersions();
    super.onInit();
  }

  Future<void> getVersions() async {
    await EasyLoading.show(
      dismissOnTap: false,
      status: 'Cargando...',
      maskType: EasyLoadingMaskType.black,
    );
    // await 2.delay();
    try {
      var response = await vp.getVersions(
        idpersonaEstudiante: GlobalMemory.to.isPersonal
            ? null
            : dashboardController.representativeSelected!.idpersonaEstudiante,
        idrol: GlobalMemory.to.isPersonal ? GlobalMemory.to.rol.idrol : null,
        isPersonal: GlobalMemory.to.isPersonal,
        token: dashboardController.modules.token,
        isStudent: GlobalMemory.to.isStudent,
      );
      if (response.ok) {
        versions.value = response.datos!;
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion ?? dontCandoIt);
        } else {
          showSnackBar(
              response.observacion ?? "Error al obtener el registro de cambios",
              type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      logger.e(e);
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "getVersions change_registers",
          token: dashboardController.modules.token);
    } finally {
      await EasyLoading.dismiss();
    }
  }
}
