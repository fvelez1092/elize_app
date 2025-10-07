import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/providers/global/user_provider.dart';
import 'package:elize/app/helpers/logger_profile.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

final logger = getLogger('SuggestionsMailboxController');

class SuggestionsMailboxController extends GetxController {
  UserProvider up;
  // final isloading = false.obs;
  SuggestionsMailboxController({required this.up});

  Future<void> sendSuggestions({required String text}) async {
    // unfocus and close keyboard
    Get.focusScope!.unfocus();
    await EasyLoading.show(
      dismissOnTap: false,
      status: 'Cargando...',
      maskType: EasyLoadingMaskType.black,
    );
    // await 2.delay();
    try {
      var response = await up.setSuggesst(
          idpersona: GlobalMemory.to.institution.idpersona,
          idPeriodo: dashboardController.representativeSelected?.idperiodo ??
              GlobalMemory.to.periodSelected.idperiodo,
          idpersonaEstudiante:
              dashboardController.representativeSelected?.idpersonaEstudiante,
          idUsuario: GlobalMemory.to.institution.idusuario,
          token: dashboardController.modules.token,
          isPersonal: GlobalMemory.to.isPersonal,
          isStudent: GlobalMemory.to.isStudent,
          sugerencia: text);
      if (response.ok) {
        Get.back();
        Get.back();
        showSnackBar(response.observacion ?? "Sugerencia enviada correctamente",
            type: TypeSnackBar.success);
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion ?? dontCandoIt);
        } else {
          showSnackBar(response.observacion ?? "Error al enviar sugerencia",
              type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      logger.e(e);
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      saveError(
          action: "post",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "sendSuggestions suggetions",
          token: dashboardController.modules.token);
    } finally {
      await EasyLoading.dismiss();
    }
  }
}
