import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/version_response_model.dart';
import 'package:elize/app/data/providers/version_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class ChangeRegistersController extends GetxController {
  VersionProvider vp;
  final versions = <VersionResponseModel>[].obs;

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
      status: 'Enviando sugerencia ...',
      maskType: EasyLoadingMaskType.black,
    );
    // await 2.delay();
    var respuesta = await vp.getVersions(
      idpersonaEstudiante:
          dashboardController.representativeSelected.idpersonaEstudiante,
      token: dashboardController.modules.token,
    );
    versions.value = respuesta;

    await EasyLoading.dismiss();
  }
}
