import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helpers/authentication_helper.dart';
import 'package:elize/app/helpers/error_management_helper.dart';
import 'package:elize/app/data/models/representative/login_response_model.dart';
import 'package:elize/app/data/models/representative/perfil_response_model.dart';
import 'package:elize/app/data/providers/global/perfil_provider.dart';
import 'package:elize/app/helpers/logger_profile.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

final logger = getLogger('ProfileController');

class ProfileController extends GetxController {
  Perfil? profile;
  late TextEditingController ciController;
  late TextEditingController namesController;
  late TextEditingController lastNameMotherController;
  late TextEditingController lastNamepatherController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController addressController;

  final isloading = false.obs;

  PerfilProvider provider;

  ProfileController({required this.provider});

  @override
  void onInit() async {
    await getProfile();
    ciController = TextEditingController(text: profile?.cedula ?? "");
    namesController = TextEditingController(text: profile?.nombres ?? "");
    lastNameMotherController =
        TextEditingController(text: profile?.apellidoMaterno ?? "");
    lastNamepatherController =
        TextEditingController(text: profile?.apellidoPaterno ?? "");
    emailController = TextEditingController(text: profile?.correo ?? "");
    phoneController = TextEditingController(text: profile?.celular ?? "");
    addressController = TextEditingController(text: profile?.direccion ?? "");

    super.onInit();
  }

  Future<void> getProfile() async {
    try {
      isloading.value = true;
      await EasyLoading.show(
        dismissOnTap: false,
        status: 'Cargando...',
        maskType: EasyLoadingMaskType.black,
      );
      // int? idRepresentativeActual = GlobalMemory.to.haveIdRepresentative();

      // var representative = GlobalMemory.to.representatives!
      //     .firstWhere((element) => element.idpersonaEstudiante == idRepresentativeActual);

      var response = await provider.getPerfil(
          idpersona: GlobalMemory.to.institution.idpersona,
          idpersonaEstudiante:
              dashboardController.representativeSelected?.idpersonaEstudiante ??
                  GlobalMemory.to.institution.idpersona,
          token: dashboardController.modules.token);
      await EasyLoading.dismiss();
      if (response.ok) {
        profile = response.datos![0];

        // showBottomPerfil(Get.context!, profile);
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          AuthenticationHelper.logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
        logger.e(e);
      await EasyLoading.dismiss();
      // if (!isFirst) {
      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      // }
      ErrorManagementHelper.reportErrorToServer(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          process: "getProfile profile repre",
          token: dashboardController.modules.token);
    }

    isloading.value = false;
  }

  Future<void> setProfile() async {
    // close focus and keyboard
    FocusScope.of(Get.context!).unfocus();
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
    int? idRepresentativeActual = GlobalMemory.to.haveIdRepresentative();
    Representative? representative;
    if (idRepresentativeActual != null) {
      representative = GlobalMemory.to.representatives!.firstWhere(
          (element) => element.idpersonaEstudiante == idRepresentativeActual);
    }
    var profileToSend = Perfil.fromJson(profile!.toJson());
    profileToSend.nombres = namesController.text;
    profileToSend.apellidoMaterno = lastNameMotherController.text;
    profileToSend.apellidoPaterno = lastNamepatherController.text;
    profileToSend.correo = emailController.text;
    profileToSend.celular = phoneController.text;
    profileToSend.direccion = addressController.text;

    var response = await provider.setPerfil(
        perfil: profileToSend,
        idpersona: GlobalMemory.to.institution.idpersona,
        idpersonaEstudiante: representative?.idpersonaEstudiante ??
            GlobalMemory.to.institution.idpersona,
        token: dashboardController.modules.token);
    await EasyLoading.dismiss();
    if (response.ok) {
      Get.back();
      Get.back();

      dashboardController.modules.nombresUsuario =
          '${profileToSend.apellidoPaterno} ${profileToSend.apellidoMaterno} ${profileToSend.nombres}';
      showSnackBar(response.observacion, type: TypeSnackBar.info);

      // showBottomPerfil(Get.context!, profile);
    } else {
      showSnackBar(response.observacion, type: TypeSnackBar.error);
    }
    // isloading.value = false;
  }

  @override
  void onClose() {}
  // void increment() => count.value++;
}
