import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/data/models/modules_response_model.dart';
import 'package:get/get.dart';

import 'package:elize_app/app/data/providers/modules_provider.dart';

class HomeController extends GetxController {
  ModulesProvider modulesProvider;
  List<Modulo> modules = [];

  HomeController({required this.modulesProvider}) {
    // modulesProvider.onInit();
  }

  @override
  void onInit() async {
    super.onInit();

    await fetchModules();
  }

  Future<void> fetchModules() async {
    var respuesta = await modulesProvider.getModules(
        idinstitucion: GlobalMemory.to.institution.idinstitucion,
        idtipoAcceso: GlobalMemory.to.tipoAcceso.idtipoAcceso,
        tipoAcceso: GlobalMemory.to.tipoAcceso.tipoAcceso,
        idpersona: GlobalMemory.to.institution.idpersona,
        idperiodo: GlobalMemory.to.representative.idperiodo,
        idpersonaEstudiante: GlobalMemory.to.representative.idpersonaEstudiante,
        plataforma: "MÓVIL",
        serie: "");
    modules = respuesta.modulos;
    // update();
  }
}
