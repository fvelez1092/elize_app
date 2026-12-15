import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/helpers/logger_profile.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:get/get.dart';

final logger = getLogger('RepresentativesController');

class RepresentativesController extends GetxController {
  final selectedIndex = (-1).obs;
  final rememberProfile = false.obs;

  void selectCard(int index) => selectedIndex.value = index;

  void continueSelection({bool rememberProfile = true}) {
    if (selectedIndex.value >= 0) {
      this.rememberProfile.value = rememberProfile;
      onTapCard(selectedIndex.value);
    }
  }

  void onTapCard(
    int index,
  ) async {
    // GlobalMemory.to.representativeSelected = index;

    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }
      if (!GlobalMemory.to.isPersonal) {
        // GlobalMemory.to.representativeSelected = index;
      } else {
        // if (GlobalMemory.to.periodSelected.roles[index].rol != "DOCENTE") {
        //   return showSnackBar("Tipo de acceso temporalmente deshabilitado", type: TypeSnackBar.warning);
        // }
        GlobalMemory.to.rolSelectedIndex = index;
      }
      var response = await fetchInitialData(
          idinstitucion: GlobalMemory.to.institution.idinstitucion,
          idperiodo: GlobalMemory.to.isPersonal
              ? GlobalMemory.to.periodSelected.idperiodo
              : GlobalMemory.to.representatives![index].idperiodo,
          idpersona: GlobalMemory.to.institution.idpersona,
          idpersonaEstudiante: GlobalMemory.to.isPersonal
              ? null
              : GlobalMemory.to.representatives![index].idpersonaEstudiante,
          indexRol: GlobalMemory.to.isPersonal
              ? GlobalMemory.to.rolSelectedIndex
              : null,
          indexPeriod: GlobalMemory.to.isPersonal
              ? GlobalMemory.to.periodSelectedIndex
              : null,
          idtipoAcceso: GlobalMemory.to.accessType.idtipoAcceso,
          tipoAcceso: GlobalMemory.to.accessType.tipoAcceso,
          // plataforma: "MÓVIL",
          serie: GlobalMemory.to.userIdDevice ?? "",
          ifFirst: true);
      if (response.ok) {
        // await GlobalMemory.to.saveModulesFromRepresentative(
        //     modules: response,
        //     id: GlobalMemory.to.representatives[index].idpersonaEstudiante);
        if (!rememberProfile.value) {
          if (GlobalMemory.to.isPersonal) {
            await GlobalMemory.to.box.remove('rolSelected');
            await GlobalMemory.to.box.remove('periodSelected');
          } else {
            await GlobalMemory.to.box.remove('idRepresentante');
          }
        }
        if (response.recuperacion) {
          await Get.offAndToNamed(Routes.confirmPassword);
          return;
        }
        Get.offAllNamed(Routes.dashboard, arguments: response);
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e) {
      logger.e(e);
      logout();
      showSnackBar("Error al cargar los módulos", type: TypeSnackBar.error);
    }
  }
}
