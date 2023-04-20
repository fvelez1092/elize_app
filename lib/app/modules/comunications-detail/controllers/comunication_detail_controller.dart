import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/comunication_dont_read_response_model.dart';
import 'package:elize/app/data/providers/comunication_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:get/get.dart';

class ComunicationDetailController extends GetxController {
  late Comunication comunication;
  late ComunicationProvider cp;
  final isLoading = true.obs;
  @override
  void onInit() async {
    super.onInit();
    cp = Get.find();

    comunication = Get.arguments;

    await getDetail();
  }

  Future<void> getDetail() async {
    await GlobalMemory.to.removeNotification();
    try {
      var detail = await cp.getDetalle(
          idPediodo: dashboardController.representativeSelected.idperiodo,
          idPersonaEstudiante:
              dashboardController.representativeSelected.idpersonaEstudiante,
          idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
          token: dashboardController.modules.token,
          idcomunicacion: comunication.id);

      comunication.archivosUrl = detail.datos[0].archivosUrl;
      comunication.emisor = detail.datos[0].emisor;
      comunication.detalle = detail.datos[0].detalle;
      comunication.archivos = detail.datos[0].archivos;
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      if (kDebugMode) {
        print(e);
      }
      showSnackBar('ups!', dontEthernet);
    }
  }
}
