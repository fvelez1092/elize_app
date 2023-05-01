import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/providers/user_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class SuggestionsMailboxController extends GetxController {
  UserProvider up;
  // final isloading = false.obs;
  SuggestionsMailboxController({required this.up});

  Future<void> sendSuggestions({required String text}) async {
    // unfocus and close keyboard
    Get.focusScope!.unfocus();
    await EasyLoading.show(
      dismissOnTap: false,
      status: 'Enviando sugerencia ...',
      maskType: EasyLoadingMaskType.black,
    );
    // await 2.delay();
    var respuesta = await up.setSuggesst(
        idpersona: GlobalMemory.to.institution.idpersona,
        idPeriodo: dashboardController.representativeSelected.idperiodo,
        idpersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        idUsuario: GlobalMemory.to.institution.idusuario,
        token: dashboardController.modules.token,
        sugerencia: text);
    if (respuesta.ok) {
      Get.back();
      Get.back();
      showSnackBar(
        respuesta.observacion, type: TypeSnackBar.info
      );
    }
    await EasyLoading.dismiss();
  }
}
