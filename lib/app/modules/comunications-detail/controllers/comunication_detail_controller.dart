import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/comunication_dont_read_response_model.dart';
import 'package:elize/app/data/providers/comunication_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:get/get.dart';

class ComunicationDetailController extends GetxController {
  late Comunication comunication;
  late ComunicationProvider cp;
  @override
  void onInit() async {
    cp = Get.find();

    comunication = Get.arguments;

    await getDetail();

    super.onInit();
  }

  Future<void> getDetail() async {
    var detail = await cp.getDetalle(
        idPediodo: dashboardController.representativeSelected.idperiodo,
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        idPersonaRepresentante: GlobalMemory.to.institution.idpersona,
        token: dashboardController.modules.token,
        idcomunicacion: comunication.id);

    comunication.archivosUrl = detail.datos[0].archivosUrl;
    comunication.emisor = detail.datos[0].emisor;
  }
}
