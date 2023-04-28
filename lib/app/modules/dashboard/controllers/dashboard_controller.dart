import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/comunication_response_model.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/data/models/notification_response_model.dart';
import 'package:elize/app/data/models/perfil_response_model.dart';
import 'package:elize/app/data/providers/perfil_provider.dart';
import 'package:elize/app/modules/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/modal_botton.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
// import 'package:pull_to_refresh/pull_to_refresh.dart';

class DashboardController extends GetxController {
  final selectedIndex = 0.obs;
  // final printAppBar = true.obs;
  late ModulesResponse modules;
  late List<Representado> representativesActives;
  late Representado representativeSelected;
// profile
  late Perfil profile;
  late TextEditingController ciController;
  late TextEditingController namesController;
  late TextEditingController lastNameMotherController;
  late TextEditingController lastNamepatherController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController adressController;

  @override
  void onInit() async {
    modules = Get.arguments;
    representativesActives = modules.representados;
    representativeSelected = representativesActives.firstWhere(
      (element) => element.idpersonaEstudiante == modules.idpersonaEstudiante,
    );
    super.onInit();
  }

  @override
  void onReady() {
    // GlobalMemory.to.streamController.sink.add(true);
    // 2.5.delay(() => checkNotification());
    if (GlobalMemory.to.dataNotification != null) {
      // showModal("title", "message");
      gotoNotification(
        c: Comunication.fromJson(
            GlobalMemory.to.dataNotification!.datos.toJson()),
        tab: Tab.COMUNICACION,
        idRepresentative:
            GlobalMemory.to.dataNotification!.datos.idpersonaEstudiante,
      );
    }
    super.onReady();
  }
  // void checkNotification() {
  //   if (GlobalMemory.to.haveNotification()!=null) {
  //      gotoNotification(
  //       dataNotification: GlobalMemory.to.dataNotification!,
  //     );

  //   }
  // }

  gotoNotification(
      {required Comunication c,
      required Tab tab,
      required int idRepresentative}) async {
    //  showModal("title", "message");

    if (tab == Tab.COMUNICACION) {
      int? idRepresentativeActual = GlobalMemory.to.haveIdRepresentative();
      if (idRepresentative == null ||
          idRepresentative != idRepresentativeActual) {
        var representative = GlobalMemory.to.representatives.firstWhere(
            (element) => element.idpersonaEstudiante == idRepresentative);

        // var modules = GlobalMemory.to.haveModulesFromRepresentative(
        //     idPerosnaEstudiante: idRepresentative);
        var modules = await fetchInitialData(
          idinstitucion: GlobalMemory.to.institution.idinstitucion,
          idperiodo: representative.idperiodo,
          idpersona: GlobalMemory.to.institution.idpersona,
          idpersonaEstudiante: representative.idpersonaEstudiante,
          idtipoAcceso: GlobalMemory.to.accessType.idtipoAcceso,
          tipoAcceso: GlobalMemory.to.accessType.tipoAcceso,
          plataforma: "MÓVIL",
          serie: GlobalMemory.to.userIdDevice!,
        );
        return Get.offAllNamed(Routes.dashboard, arguments: modules);
      }
      Get.find<ComunicationsController>().onTapComunication(c, fromHome: true);

      // remove notification
      GlobalMemory.to.dataNotification = null;
    }
  }

  void onItemTapped(int index) {
    selectedIndex.value = index;
  }

  void onTapCardChangeRepresentative(int index) async {
    // GlobalMemory.to.representativeSelected = index;
    try {
      var modules = await fetchInitialData(
        idinstitucion: GlobalMemory.to.institution.idinstitucion,
        idperiodo: representativesActives[index].idperiodo,
        idpersona: GlobalMemory.to.institution.idpersona,
        idpersonaEstudiante: representativesActives[index].idpersonaEstudiante,
        idtipoAcceso: GlobalMemory.to.accessType.idtipoAcceso,
        tipoAcceso: GlobalMemory.to.accessType.tipoAcceso,
        plataforma: "MÓVIL",
        serie: GlobalMemory.to.userIdDevice!,
      );
      Get.offAllNamed(Routes.dashboard, arguments: modules);
    } on Exception catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  Future getPerfil() async {
    // loadingProfile.value = true;
    await EasyLoading.show(
      dismissOnTap: false,
      status: 'Cargando Perfil ...',
      maskType: EasyLoadingMaskType.black,
    );
    int? idRepresentativeActual = GlobalMemory.to.haveIdRepresentative();

    var representative = GlobalMemory.to.representatives.firstWhere(
        (element) => element.idpersonaEstudiante == idRepresentativeActual);

    var provider = Get.find<PerfilProvider>();
    var response = await provider.getPerfil(
        idpersona: GlobalMemory.to.institution.idpersona,
        idpersonaEstudiante: representative.idpersonaEstudiante,
        token: dashboardController.modules.token);
    await EasyLoading.dismiss();
    if (response.ok) {
      profile = response.datos![0];
      ciController = TextEditingController(text: profile.cedula);
      namesController = TextEditingController(text: profile.nombres);
      lastNameMotherController =
          TextEditingController(text: profile.apellidoMaterno);
      lastNamepatherController =
          TextEditingController(text: profile.apellidoPaterno);
      emailController = TextEditingController(text: profile.correo);
      phoneController = TextEditingController(text: profile.celular);
      adressController = TextEditingController(text: profile.direccion);
      showBottomPerfil(Get.context!, profile);
    }
    else{
       showSnackBar("Error", response.observacion);
    }
    // loadingProfile.value = false;
  }

  void logOut() {
    GlobalMemory.to.box.erase();
    Get.offAllNamed(Routes.login);
  }
}
